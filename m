Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LuoII-0007in-5O
	for mharc-grub-devel@gnu.org; Fri, 17 Apr 2009 09:39:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LuoIE-0007go-Ih
	for grub-devel@gnu.org; Fri, 17 Apr 2009 09:39:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LuoI9-0007eB-KP
	for grub-devel@gnu.org; Fri, 17 Apr 2009 09:39:45 -0400
Received: from [199.232.76.173] (port=47753 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LuoI9-0007e4-DS
	for grub-devel@gnu.org; Fri, 17 Apr 2009 09:39:41 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:20443)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LuoI8-0006Xm-TX
	for grub-devel@gnu.org; Fri, 17 Apr 2009 09:39:41 -0400
Received: by ti-out-0910.google.com with SMTP id b6so575066tic.10
	for <grub-devel@gnu.org>; Fri, 17 Apr 2009 06:39:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=sSDy03E//zm6sZ/Z9Wkj5qJez3Pswlp4zCwxqXaygs8=;
	b=uLI6641Mgb5wnUzNqLwZFGI2pBY7ztMgn8I6L1gSOayIiYBPvflYypgQh+0eOj3Q2x
	bi26dPJuY4bEpU5Al91eurb7JWSOOy6YK2lFfgsa9leiMgiSJYB/cjfl0lJKnPsLcaVg
	Tm/CubCq/GPZJZ8OvRjnNmNx9xuynS596QFNs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=NDJJBEhYViwIGzGvbh4d6mI73ooJbjADAjAPHz52rhJ7YpOYYrPigHG7FejqrLJCxy
	H4MipbsiJnk/D6UuQSYEXwckVMb5+GjwDMugDKnyA6FtwiYqSxCsBufyGE3z5I14dvZ0
	jk6Mp+Rk7e5Q5GUd3Chf7bwNqXz6NeDISoA1I=
MIME-Version: 1.0
Received: by 10.110.7.18 with SMTP id 18mr2839999tig.54.1239975577774; Fri, 17 
	Apr 2009 06:39:37 -0700 (PDT)
In-Reply-To: <49E867D6.1050703@gmail.com>
References: <ca0f59980904111039h12ed9ccbn639fc676b6d6f4b0@mail.gmail.com>
	<49E867D6.1050703@gmail.com>
Date: Fri, 17 Apr 2009 21:39:37 +0800
Message-ID: <ca0f59980904170639v76e57e36tbc18802b25c3ddfd@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split #4: text menu separation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 17 Apr 2009 13:39:47 -0000

Hi,

With the handler.lst patch,  commands to switch between different
handler are registered automatically. For example, you can start the
text menu with this command:

menu_viewer.text


On Fri, Apr 17, 2009 at 7:28 PM, phcoder <phcoder@gmail.com> wrote:
> Hello. Couldn't this be done by transforming menu viewer to a command? What
> are pros and contras of both approaches?
> Bean wrote:
>>
>> Hi,
>>
>> This patch moves menu_text.c to menu/text/, and it changes
>> grub_menu_viewer structure as handler.
>>
>>
>>
>> ------------------------------------------------------------------------
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Bean


