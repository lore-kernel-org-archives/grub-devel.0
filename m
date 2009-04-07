Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrG11-0003pd-LA
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2009 14:27:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrG0y-0003pV-Tq
	for grub-devel@gnu.org; Tue, 07 Apr 2009 14:27:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrG0t-0003ot-Ol
	for grub-devel@gnu.org; Tue, 07 Apr 2009 14:27:15 -0400
Received: from [199.232.76.173] (port=52560 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrG0t-0003oq-Iv
	for grub-devel@gnu.org; Tue, 07 Apr 2009 14:27:11 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:14809)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LrG0s-00041t-Sq
	for grub-devel@gnu.org; Tue, 07 Apr 2009 14:27:11 -0400
Received: by ti-out-0910.google.com with SMTP id y8so2259903tia.10
	for <grub-devel@gnu.org>; Tue, 07 Apr 2009 11:27:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=K8De0Z9mGYq+HhkAze0zTFlM07jH40Xqy/TClVZXJn0=;
	b=H/4076uUWKPm3JBYjwe403hzigA4rMZ4MS4EpCixDjd1oRIOr13+TlYKR9cbWFZwuI
	G/EX1OdgT0JEBxwNdsbVrS5osXc4EK814r9dl5rYbWxg8hu6Wz0ZJqclrEs+EfWZ6H2C
	/aKeyluA5MPXM73KNL8b/7F/ySz3lYiF/NptE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=o7aGCCvHUFMPnPCycAjdb4c9NKCm3F/vWdwymgcI33ZJfaY8CiryknDtN35Bd9VwJi
	9BK3kpRRwPyjUJCwLNCvsAdQeFBHW5K4uQQEQAzX7yHrAEov72qbvWcQXB/JooyPabPY
	mtGhDTt4prFIN+TAxZ3yTslxXtF66Mv9BkMAo=
MIME-Version: 1.0
Received: by 10.110.8.5 with SMTP id 5mr522558tih.27.1239128827548; Tue, 07 
	Apr 2009 11:27:07 -0700 (PDT)
In-Reply-To: <49DB7C30.8080209@nic.fi>
References: <ca0f59980904070731q619d324fg5a3b50880fc3734e@mail.gmail.com>
	<49DB7C30.8080209@nic.fi>
Date: Wed, 8 Apr 2009 02:27:07 +0800
Message-ID: <ca0f59980904071127u3ac910d0qe0e78c5f2501f2fe@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] LUA script engine for grub2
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
X-List-Received-Date: Tue, 07 Apr 2009 18:27:17 -0000

2009/4/8 Vesa J=E4=E4skel=E4inen <chaac@nic.fi>:
> Bean wrote:
>> Hi,
>>
>> This patch integrate the LUA script engine to grub2. Before applying
>> this patch, you should apply the split module patch split_3.diff
>> first.
>>
>> BTW, I forget to add Makefile.in the previous split_3.diff, so that
>> handler.lst will not be generated, I include it in this one.
>>
>> To try the LUA engine, you can enter command line, and use:
>>
>> parser.lua
>>
>> Inside lua, you can use grub.run to execute grub commands, such as:
>>
>> grub.run("ls", "-l")
>>
>> To switch back to sh, you can run this command:
>>
>> grub.run("parser.sh")
>
> I would prefer something like grub.return or grub.exit, or something
> like that if really needed.

Hi,

I add a grub library to lua, now it only contain grub.run, but it
would be easy to add more function. I think it would be useful to add
function to interface with the video subsystem directly, so that lua
can be used to control the dynamic drawing of ui components.

> Here is something that I would like that it can do:
>
> In GUI definition:
>
> action=3D"lua:grub.run(\"ls\", \"-l\")" and action=3D"my_lua_action.lua"
>
> or just
>
> action=3D"lua:my_lua_action.lua"
>
> and
>
> action=3D"ls -l" or action=3D"(ba)sh:ls -l"
>
> This way one could use both grub bash scripting and lua scripting.
>
> Now if something is being executed in my_lua_action.lua and execution
> comes to the end it should return to calling code.
>
> grub_lua_execute_file("<file name to lua script>");
> grub_lua_execute("<lua commands>");

In fact, I have extended the configfile command to accept parser parameter:

configfile /new_script.lua lua

or

source /script.lua lua

It would change to lua and parse script.lua, then switch back to the old pa=
rser.

--=20
Bean


