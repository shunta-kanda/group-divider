class GroupsController < ApplicationController
  def index
    # トップページの表示
  end
  
  def create
    # フォームから送られてきたデータを取得
    members = params[:members].split("\n").map(&:strip).reject(&:blank?)
    group_count = params[:group_count].to_i
    
    # グループ分けのロジック
    @groups = divide_into_groups(members, group_count)
    
    render :result
  end
  
  private
  
  def divide_into_groups(members, group_count)
    # メンバーをシャッフルしてグループ数で分割
    shuffled = members.shuffle
    groups = Array.new(group_count) { [] }
    
    shuffled.each_with_index do |member, index|
      groups[index % group_count] << member
    end
    
    groups
  end
end
