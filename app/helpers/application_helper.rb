module ApplicationHelper
  def link_to_add_test(name, f, association, **args)
    new_object = f.object.send(association).klass.new
    id = new_object.object_id

    # Crea una nueva pregunta al crear un nuevo test
    new_question = new_object.questions.build
    # Crea una nueva alternativa para la pregunta
    new_alternative = new_question.alternatives.build

    # Construye los campos para el test, la pregunta y la alternativa
    fields = f.simple_fields_for(association, new_object, child_index: id) do |builder|
      render(association.to_s.singularize, f: builder) 
      # builder.simple_fields_for(:questions, new_question) do |question_builder|
      #   render('question', f: question_builder) +
      #   question_builder.simple_fields_for(:alternatives, new_alternative) do |alternative_builder|
      #     render('alternative', f: alternative_builder)
      #   end
      # end
    end

    link_to(name, '#', class: "add_fields " + args[:class], data: { id: id, fields: fields.gsub("\n", "") })
  end
  

  def link_to_add_question(name, f, association, **args)
    new_object = f.object.send(association).klass.new
    id = new_object.object_id

    # Crea una nueva alternativa al crear una nueva pregunta
    new_alternative = new_object.alternatives.build

    # Construye los campos para la pregunta y la alternativa
    fields = f.simple_fields_for(association, new_object, child_index: id) do |builder|
      render(association.to_s.singularize, f: builder) 
      # Aquí, renderiza la alternativa usando un bloque
      # builder.simple_fields_for(:alternatives, new_alternative) do |alternative_builder|
      #   render('alternative', f: alternative_builder)
      # end
    end

    link_to(name, '#', class: "add_fields_question " + args[:class], data: { id: id, fields: fields.gsub("\n", "") })
  end

  def link_to_add_alternative(name, f, association, **args)
    new_alternative = f.object.send(association).klass.new
    id = new_alternative.object_id
    fields = f.simple_fields_for(association, new_alternative, child_index: id) do |builder|
      render('alternative', f: builder) # Renderiza la vista para las alternativas
    end
    link_to(name, '#', class: "add_fields_alternative " + args[:class], data: {id: id, fields: fields.gsub("\n", "")})
  end
end
