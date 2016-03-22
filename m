Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aiRLv-000133-Ms
	for mharc-grub-devel@gnu.org; Tue, 22 Mar 2016 14:48:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54767)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aiRLs-000123-W4
	for grub-devel@gnu.org; Tue, 22 Mar 2016 14:48:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aiRLr-0007Z9-GS
	for grub-devel@gnu.org; Tue, 22 Mar 2016 14:48:24 -0400
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:34659)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aiRLr-0007Ya-4R
	for grub-devel@gnu.org; Tue, 22 Mar 2016 14:48:23 -0400
Received: by mail-wm0-x236.google.com with SMTP id p65so205123810wmp.1
	for <grub-devel@gnu.org>; Tue, 22 Mar 2016 11:48:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=uNHCtaywlKu7O4X24EdwjvgJ3HdyzkjXNhwv0GfTYdk=;
	b=d1gYIdhzMA573voq7YBSG/Ts9Bz5SDa+s7t1A+B4VCwX3vWrSaPWjBlCTqbIxtfgDx
	uvt2UqnvTy+xOvOXz86l2Q0OfQb3y9J3Kqkbc9IjCYCn/1yugZaT3ULdGFk6A41JbXIY
	nlrRqlRDlg6ztBZcLmWzrOJcbDZvFf2MbPolcFmPLGiR0jQ/w70oP6q/ofUsJGNGqY/c
	m8c7rUSgP9iGjtXYJH0T4crHjZRLM+huugibpxzQpDiE88+wd6gJDgyt6RxnNYROljua
	8eJOJ+I4w3sLUCYPr7IQnMjKmOVAZ8HtWW6MsY/xAqZJ5KUpNecbnRTLCzqLp+RNCRqH
	xUwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=uNHCtaywlKu7O4X24EdwjvgJ3HdyzkjXNhwv0GfTYdk=;
	b=EPAcfJEFbeO4ds/Mn/mX1Zux+VLRYGG8Mu8KSlygJQDTa9X1pxtpz0hR5l1RhqvwqV
	+3/YXIWZrpYE004Byu1fIE8XGFqS36Zgid/ZUpp1qZ8pCD7Ej0g8DRCFnDEp8xJz0S4g
	9BAszW3IMDpqq+2ZQkcdHPWvwkHukMX/9HNUjnpfkx6VxXnbmwmOTmDwYXYebrm7BBlh
	XvZpOg/vpaboOsJAWkk3Hjy/eQ5rtRYVSToP3A8rYqKiBVIKBivzvX0DG3CjOxU62BJ/
	C405ErA9cPwFWc94paZM0j/m9tJ2BbcUBmLuCYixkLQkhTD4n7aCMUVT8yCtBdSaLbgn
	pDcg==
X-Gm-Message-State: AD7BkJLFL+KKAI45ya5S4D5GgNAsOx3QOae1lTav6nVZ8raRYCNxSZ+4c8J6OtiNC5BJsUnCJmZZb8jLUO6UJA==
X-Received: by 10.194.60.20 with SMTP id d20mr42423922wjr.109.1458672501932;
	Tue, 22 Mar 2016 11:48:21 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
In-Reply-To: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Mar 2016 18:48:12 +0000
Message-ID: <CAEaD8JPfxD4ToeYjkapUK-CkyFrQ-3XL8yK3aEoBC2QbeXvLtQ@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: The development of GRUB 2 <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>, 
	Peter Jones <pjones@redhat.com>, Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=047d7b86c8da52499a052ea7a83c
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Tue, 22 Mar 2016 18:48:26 -0000

--047d7b86c8da52499a052ea7a83c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Sorry, for delay. We have a busy period at work but it should end soon.
I've put up the list of tasks for 2.02 in a doc:
https://docs.google.com/document/d/1O6wveo1_WsAyEHMD041xMYvhDTDp3jQYzmqkgBx=
57HM/edit?usp=3Dsharing
.
If some of them turn out too much work or too tricky, they can still be
removed. If your task is not in the list, you have asked for 2.02 and I
haven't specifically replied to you that it's not ok for 2.02, then I've
forgotten it. In this case please email me privately.

Le Wed, Mar 2, 2016 =C3=A0 7:01 AM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> a =C3=A9crit :

> Hello, all. I went through the list of bugs and created a shortlist of
> bugs that need to be looked at for 2.02. I have marked them with
> plan_release_id set to 2.02.
> Statistics: [1]
> Search (with loads of false positives unfortunately): [2]
> Not every bug there is a release blocker, for some of them it just would
> be nice to know status before releasing. Some of them are probably alread=
y
> fixed.
>
> Additionally I created a category "Hardware specific" [3]. Bugs there are
> not release blockers but fixing them could benefit the release.
>
> I would also appreciate if distros would tell which patches they would
> carry if 2.02 was released as it is now. If some patches are in more than=
 1
> distro we probably need to look into including them.
>
> Please bring up any tasks that needs to be done in your opinion for 2.02
> and not mentioned as separate thread with [2.02] in subject line.
>
> I would like to come up with a complete list of 2.02 blockers in one week
> time, so that we can have a reasonable timeline
>
> [1]
> https://savannah.gnu.org/bugs/reporting.php?group_id=3D68&field=3Dplan_re=
lease_id
> [2]
> https://savannah.gnu.org/search/?type_of_search=3Dbugs&words=3Dplan_relea=
se_id+2.02&only_group_id=3D68&offset=3D0&max_rows=3D25#results
> [3]
> https://savannah.gnu.org/bugs/index.php?go_report=3DApply&group=3Dgrub&fu=
nc=3Dbrowse&set=3Dcustom&msort=3D1&report_id=3D101&advsrch=3D1&status_id%5B=
%5D=3D1&resolution_id%5B%5D=3D0&submitted_by%5B%5D=3D0&assigned_to%5B%5D=3D=
0&category_id%5B%5D=3D0&bug_group_id%5B%5D=3D105&severity%5B%5D=3D0&priorit=
y%5B%5D=3D0&summary=3D&details=3D&sumORdet=3D0&history_search=3D0&history_f=
ield=3D0&history_event=3Dmodified&history_date_dayfd=3D2&history_date_month=
fd=3D3&history_date_yearfd=3D2016&chunksz=3D50&spamscore=3D5&boxoptionwante=
d=3D1#options
>
>

--047d7b86c8da52499a052ea7a83c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Sorry, for delay. We have a busy period at work but it sho=
uld end soon. I&#39;ve put up the list of tasks for 2.02 in a doc:=C2=A0<a =
href=3D"https://docs.google.com/document/d/1O6wveo1_WsAyEHMD041xMYvhDTDp3jQ=
YzmqkgBx57HM/edit?usp=3Dsharing">https://docs.google.com/document/d/1O6wveo=
1_WsAyEHMD041xMYvhDTDp3jQYzmqkgBx57HM/edit?usp=3Dsharing</a>=C2=A0. If some=
 of them turn out too much work or too tricky, they can still be removed. I=
f your task is not in the list, you have asked for 2.02 and I haven&#39;t s=
pecifically replied to you that it&#39;s not ok for 2.02, then I&#39;ve for=
gotten it. In this case please email me privately.<br><br><div class=3D"gma=
il_quote"><div dir=3D"ltr">Le=C2=A0Wed, Mar 2, 2016 =C3=A0=C2=A07:01 AM, Vl=
adimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com=
">phcoder@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><div dir=3D"ltr">Hello, all. I went through the list of bugs =
and created a shortlist of bugs that need to be looked at for 2.02. I have =
marked them with plan_release_id set to 2.02.=C2=A0<div>Statistics: [1]</di=
v><div>Search (with loads of false positives unfortunately): [2]<br></div><=
div>Not every bug there is a release blocker, for some of them it just woul=
d be nice to know status before releasing. Some of them are probably alread=
y fixed.</div><div><br></div><div>Additionally I created a category &quot;H=
ardware specific&quot; [3]. Bugs there are not release blockers but fixing =
them could benefit the release.</div><div><br></div><div>I would also appre=
ciate if distros would tell which patches they would carry if 2.02 was rele=
ased as it is now. If some patches are in more than 1 distro we probably ne=
ed to look into including them.=C2=A0</div><div><br></div><div>Please bring=
 up any tasks that needs to be done in your opinion for 2.02 and not mentio=
ned as separate thread with [2.02] in subject line.</div><div><br></div><di=
v>I would like to come up with a complete list of 2.02 blockers in one week=
 time, so that we can have a reasonable timeline</div><div><br></div><div>[=
1] <a href=3D"https://savannah.gnu.org/bugs/reporting.php?group_id=3D68&amp=
;field=3Dplan_release_id" target=3D"_blank">https://savannah.gnu.org/bugs/r=
eporting.php?group_id=3D68&amp;field=3Dplan_release_id</a><br></div><div>[2=
] <a href=3D"https://savannah.gnu.org/search/?type_of_search=3Dbugs&amp;wor=
ds=3Dplan_release_id+2.02&amp;only_group_id=3D68&amp;offset=3D0&amp;max_row=
s=3D25#results" target=3D"_blank">https://savannah.gnu.org/search/?type_of_=
search=3Dbugs&amp;words=3Dplan_release_id+2.02&amp;only_group_id=3D68&amp;o=
ffset=3D0&amp;max_rows=3D25#results</a></div><div>[3] =C2=A0<a href=3D"http=
s://savannah.gnu.org/bugs/index.php?go_report=3DApply&amp;group=3Dgrub&amp;=
func=3Dbrowse&amp;set=3Dcustom&amp;msort=3D1&amp;report_id=3D101&amp;advsrc=
h=3D1&amp;status_id%5B%5D=3D1&amp;resolution_id%5B%5D=3D0&amp;submitted_by%=
5B%5D=3D0&amp;assigned_to%5B%5D=3D0&amp;category_id%5B%5D=3D0&amp;bug_group=
_id%5B%5D=3D105&amp;severity%5B%5D=3D0&amp;priority%5B%5D=3D0&amp;summary=
=3D&amp;details=3D&amp;sumORdet=3D0&amp;history_search=3D0&amp;history_fiel=
d=3D0&amp;history_event=3Dmodified&amp;history_date_dayfd=3D2&amp;history_d=
ate_monthfd=3D3&amp;history_date_yearfd=3D2016&amp;chunksz=3D50&amp;spamsco=
re=3D5&amp;boxoptionwanted=3D1#options" target=3D"_blank">https://savannah.=
gnu.org/bugs/index.php?go_report=3DApply&amp;group=3Dgrub&amp;func=3Dbrowse=
&amp;set=3Dcustom&amp;msort=3D1&amp;report_id=3D101&amp;advsrch=3D1&amp;sta=
tus_id%5B%5D=3D1&amp;resolution_id%5B%5D=3D0&amp;submitted_by%5B%5D=3D0&amp=
;assigned_to%5B%5D=3D0&amp;category_id%5B%5D=3D0&amp;bug_group_id%5B%5D=3D1=
05&amp;severity%5B%5D=3D0&amp;priority%5B%5D=3D0&amp;summary=3D&amp;details=
=3D&amp;sumORdet=3D0&amp;history_search=3D0&amp;history_field=3D0&amp;histo=
ry_event=3Dmodified&amp;history_date_dayfd=3D2&amp;history_date_monthfd=3D3=
&amp;history_date_yearfd=3D2016&amp;chunksz=3D50&amp;spamscore=3D5&amp;boxo=
ptionwanted=3D1#options</a></div><div><br></div></div></blockquote></div></=
div>

--047d7b86c8da52499a052ea7a83c--

