Feature: API Automation Demo with Karate

  Scenario: GET post by id
    Given url 'https://jsonplaceholder.typicode.com/posts/1'
    When method GET
    Then status 200
    And match response.id==1

   Scenario: POST a new post
     Given url 'https://jsonplaceholder.typicode.com/posts'
     And request{title:'SDET Portfolio',body:'Karate DSL project',userId:101}
     When method POST
     Then status 201
     And match response.title == 'SDET Portfolio'
