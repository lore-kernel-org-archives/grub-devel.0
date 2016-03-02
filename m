Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ab3rV-00050q-0Z
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2016 05:18:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50892)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab3rR-0004vK-VW
	for grub-devel@gnu.org; Wed, 02 Mar 2016 05:18:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab3rQ-0006sM-FL
	for grub-devel@gnu.org; Wed, 02 Mar 2016 05:18:29 -0500
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:35551)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab3rQ-0006sA-1W
	for grub-devel@gnu.org; Wed, 02 Mar 2016 05:18:28 -0500
Received: by mail-wm0-x229.google.com with SMTP id l68so77433730wml.0
	for <grub-devel@gnu.org>; Wed, 02 Mar 2016 02:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=DrEndPp2IivLr8TIKhjN8Uf7YJbe+SXxRLPegXmNL8Q=;
	b=thJbYZhmhPzkGZwoxKdOaPZxk8Atz7IuC26J6Sc8zRURlmo/kOsBWQuHHZWZ+IrHha
	A9h9LJCfff79w9jb3eR7csfA2r7b4dbw5+RUmZ6ejq/TIwF3n00Az9odCsNDQJ3hHCDM
	8+O0yVljuzQuZtEk7Lv/ptDxaineRpKTl7x6LEYqWXZCXjp4D67TMvirCQ9FCOFJ9ibl
	d6WrvEXRc0kqSSiRoag3af391ZUBgiSsALoqDTaLZhRV2KUiljIkcYoA/DbPswDnA56w
	x78ov6rkT+NMvsqmaVsOeKJI9ItmaMavSBx1lXTEEIoXiI1YJAnsVcGO44NqI4h11RHv
	qfGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=DrEndPp2IivLr8TIKhjN8Uf7YJbe+SXxRLPegXmNL8Q=;
	b=IV+HeRvy66u6ktWyj5XPoj8+bcxX5iT345+Q18HJZMQ1fAEeaH70A1qzqhWFN1HTAZ
	F2aHBXDd2M9pOwzSUwwNwtCVvcf49nc7T+he3cRzZtADyGA7K21cHpyBWy42XF8G4fIT
	LfJqmn44XmrNge8npIzmu7W7orDQDuGJNROmPmbzg4W6v2a/kWZ4sQUadOTTVxPL116/
	IXl3Cc34wg40LX8pFPRu0cBWJ/uJEC/jniqPUHC7UMee05pRFc6V3jVkEpLOYIVT8LHr
	2VmNPb3ObwqA8zsEKHoV2jL3DRoPgyUCya3tK7kmdiV8WWUT/ilnxGLOXc+PRnwo/qHi
	quDw==
X-Gm-Message-State: AD7BkJIz94TSRnTcpdtsrrjZ8B2gmbwISLzw4akiVn8YrFbS8gtdG13R+vyP18iT0lRb4/MsiUDWgJRJG+arBA==
X-Received: by 10.28.95.86 with SMTP id t83mr3489876wmb.86.1456913907456; Wed,
	02 Mar 2016 02:18:27 -0800 (PST)
MIME-Version: 1.0
References: <56D30278.1090204@gmail.com> <56D32316.5040806@gmail.com>
	<56D323D3.7040909@gmail.com>
	<CAEaD8JPE9tO6FFHn1UJQsotzfSg2BoXT3hRfoZNUd13PWNAYWw@mail.gmail.com>
	<56D5E913.3090306@gmail.com>
	<CAEaD8JNxbdXjUAnAZ-JvpPK1S0HZCTV-Nj78=Z8Fg2iDcEAmYg@mail.gmail.com>
In-Reply-To: <CAEaD8JNxbdXjUAnAZ-JvpPK1S0HZCTV-Nj78=Z8Fg2iDcEAmYg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 02 Mar 2016 10:18:17 +0000
Message-ID: <CAEaD8JN=kwbn9FsPkBYQKLV8-1wgryq9OYy+Xb4_4GKQhJCynQ@mail.gmail.com>
Subject: Re: 2.02~beta3 release
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1148dfbeec20c8052d0e334f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Mar 2016 10:18:31 -0000

--001a1148dfbeec20c8052d0e334f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Fixed. Thank you for reporting

Le Tue, Mar 1, 2016 =C3=A0 11:14 AM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> a =C3=A9crit :

> My mistake. I'm going to fix it
>
> Le mar. 1 mars 2016 20:10, Andrei Borzenkov <arvidjaar@gmail.com> a
> =C3=A9crit :
>
>> 29.02.2016 11:16, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>> > On Sunday, February 28, 2016, Andrei Borzenkov <arvidjaar@gmail.com>
>> wrote:
>> >
>> >> 28.02.2016 19:40, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> >>> You forgot to tag GIT. I think we discussed that release tag should =
be
>> >>> signed, not sure if this is achievable.
>> >>
>> >> Oh, sorry, was confused that tag name pattern is different from beta2=
.
>> >> We should pick one rule and stick to it (I do not really care which).
>> >>
>> >> I added signed tag in both formats now. Thank you for reminder.
>> >
>>
>>
>> Something is strange.
>>
>> bor@bor-Latitude-E5450:~/src/grub$ git log -n2 grub-2.02-beta3
>> commit b4fc7bc2fdfbcb726e9094d8b1848b393364de77
>> Merge: c4748ea 8207874
>> Author: Vladimir Serbinenko <phcoder@gmail.com>
>> Date:   Sun Feb 28 15:22:52 2016 +0100
>>
>>     Merge branch 'master' into next
>>
>> commit 8207874e5d0d05159fd8c531c87f0f6e4653b8a6
>> Author: Vladimir Serbinenko <phcoder@gmail.com>
>> Date:   Sun Feb 28 03:07:41 2016 +0100
>>
>>     Release 2.02~beta3
>>
>> bor@bor-Latitude-E5450:~/src/grub$ git log -n2 master
>> commit d017ea8ede3f76aaf6b6c9dabe3e96af0eebd395
>> Author: Andrei Borzenkov <arvidjaar@gmail.com>
>> Date:   Sun Feb 28 21:52:08 2016 +0300
>>
>>     NEWS update
>>
>> commit 8207874e5d0d05159fd8c531c87f0f6e4653b8a6
>> Author: Vladimir Serbinenko <phcoder@gmail.com>
>> Date:   Sun Feb 28 03:07:41 2016 +0100
>>
>>     Release 2.02~beta3
>>
>>
>> I expected tag to point to commit
>> 8207874e5d0d05159fd8c531c87f0f6e4653b8a6 on master.
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--001a1148dfbeec20c8052d0e334f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Fixed. Thank you for reporting</div><br><div class=3D"gmai=
l_quote"><div dir=3D"ltr">Le=C2=A0Tue, Mar 1, 2016 =C3=A0=C2=A011:14 AM, Vl=
adimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com=
">phcoder@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><p dir=3D"ltr">My mistake. I&#39;m going to fix it</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mar. 1 mars 2016 20:10, =
Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blan=
k">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">29.02.2016 11:16, Vladimir &#39;phcoder&#39; Serbinenko =D0=
=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; On Sunday, February 28, 2016, Andrei Borzenkov &lt;<a href=3D"mailto:a=
rvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:<br=
>
&gt;<br>
&gt;&gt; 28.02.2016 19:40, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=B5=D1=82:=
<br>
&gt;&gt;&gt; You forgot to tag GIT. I think we discussed that release tag s=
hould be<br>
&gt;&gt;&gt; signed, not sure if this is achievable.<br>
&gt;&gt;<br>
&gt;&gt; Oh, sorry, was confused that tag name pattern is different from be=
ta2.<br>
&gt;&gt; We should pick one rule and stick to it (I do not really care whic=
h).<br>
&gt;&gt;<br>
&gt;&gt; I added signed tag in both formats now. Thank you for reminder.<br=
>
&gt;<br>
<br>
<br>
Something is strange.<br>
<br>
bor@bor-Latitude-E5450:~/src/grub$ git log -n2 grub-2.02-beta3<br>
commit b4fc7bc2fdfbcb726e9094d8b1848b393364de77<br>
Merge: c4748ea 8207874<br>
Author: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=
=3D"_blank">phcoder@gmail.com</a>&gt;<br>
Date:=C2=A0 =C2=A0Sun Feb 28 15:22:52 2016 +0100<br>
<br>
=C2=A0 =C2=A0 Merge branch &#39;master&#39; into next<br>
<br>
commit 8207874e5d0d05159fd8c531c87f0f6e4653b8a6<br>
Author: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=
=3D"_blank">phcoder@gmail.com</a>&gt;<br>
Date:=C2=A0 =C2=A0Sun Feb 28 03:07:41 2016 +0100<br>
<br>
=C2=A0 =C2=A0 Release 2.02~beta3<br>
<br>
bor@bor-Latitude-E5450:~/src/grub$ git log -n2 master<br>
commit d017ea8ede3f76aaf6b6c9dabe3e96af0eebd395<br>
Author: Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com" target=
=3D"_blank">arvidjaar@gmail.com</a>&gt;<br>
Date:=C2=A0 =C2=A0Sun Feb 28 21:52:08 2016 +0300<br>
<br>
=C2=A0 =C2=A0 NEWS update<br>
<br>
commit 8207874e5d0d05159fd8c531c87f0f6e4653b8a6<br>
Author: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=
=3D"_blank">phcoder@gmail.com</a>&gt;<br>
Date:=C2=A0 =C2=A0Sun Feb 28 03:07:41 2016 +0100<br>
<br>
=C2=A0 =C2=A0 Release 2.02~beta3<br>
<br>
<br>
I expected tag to point to commit<br>
8207874e5d0d05159fd8c531c87f0f6e4653b8a6 on master.<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></blockquote></div>

--001a1148dfbeec20c8052d0e334f--

