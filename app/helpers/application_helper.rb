module ApplicationHelper
  def link_to_add_row(name, f, association, **args)
    new_object = f.object.send(association).klass.new
    id = new_object.object_id
    fields = f.simple_fields_for(association, new_object, child_index: id) do |builder|
      render(association.to_s.singularize, f: builder)
    end
    link_to(name, '#', class: "add_fields " + args[:class], data: {id: id, fields: fields.gsub("\n", "")})
  end

  def link_to_add_question(name, f, association, **args)
    new_question = f.object.send(association).klass.new
    id = new_question.object_id
    fields = f.simple_fields_for(association, new_question, child_index: id) do |builder|
      render('question', f: builder) # Renderiza la vista para las preguntas
    end
    link_to(name, '#', class: "add_fields " + args[:class], data: {id: id, fields: fields.gsub("\n", "")})
  end

  def link_to_add_alternative(name, f, association, **args)
    new_alternative = f.object.send(association).klass.new
    id = new_alternative.object_id
    fields = f.simple_fields_for(association, new_alternative, child_index: id) do |builder|
      render('alternative', f: builder) # Renderiza la vista para las alternativas
    end
    link_to(name, '#', class: "add_fields " + args[:class], data: {id: id, fields: fields.gsub("\n", "")})
  end
end
