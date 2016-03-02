Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ab8HE-0003vA-ES
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2016 10:01:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46431)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab8H6-0003sP-As
	for grub-devel@gnu.org; Wed, 02 Mar 2016 10:01:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab8H5-0004yj-6F
	for grub-devel@gnu.org; Wed, 02 Mar 2016 10:01:16 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:37338)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab8H4-0004yb-Rv
	for grub-devel@gnu.org; Wed, 02 Mar 2016 10:01:15 -0500
Received: by mail-wm0-x236.google.com with SMTP id p65so81727672wmp.0
	for <grub-devel@gnu.org>; Wed, 02 Mar 2016 07:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to;
	bh=iiC0XgJ1mOYY/as5vSI07yUEmn2ADcgVhCTqbNHxD8w=;
	b=guDLxnynO5v/Y32t41GdTTLddKLL7Z3i0RTa2K8WGmb48NmfyKybwxoQUu5Csiy6oi
	2+TyP6hZsJAgtQFTddGUQbl+qCyNGR9ic8XqbF82nj6Otr6oYZ+q0xHWeE8vFBDScvJW
	PvLXvqi4LON/s6B59jkdmAqfwAf5u8NjbcmLXnM3zqCgVkbG39UI0e75loydzfCZLg1J
	AYRkviD4r9z3NTqZ8tvAOAwTYZdFtpyDqJIDSlhXEUqLrd0YraC/iqi6O0vtYSs97/fH
	/X9bO3ctUWYYO6WeOGDsm1hu/uYNEJERogvuLQ7J7DXakqX/9xMw/4wya7PzRcDL5txU
	UnCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=iiC0XgJ1mOYY/as5vSI07yUEmn2ADcgVhCTqbNHxD8w=;
	b=GZrozZr4km8iHixGDyCt3C/FvIo2mz7HXCUkM6BsfmR7qM5MMHPsm230+wPqB/uP2L
	hjJ0Q6IWpxbDnaW8gkpNLk+dTtO3ef1BUOzgL5TmOQPu6pgb2FUjpmcffTCDrfxiFxk6
	EDXQcNBfGHBI5OdsrPkl/alzJRkXtQPRewCB2ZO4Ur+XR+GcBbGDexvBmZwDUa2MeiSk
	/nAN27bjlvhS4dwH+wGReGm7zflIRphEgoYRDJxNolUHQ+sP4bf+J22IvkpOEmT3THXu
	+P1IVlyfq7U5s7WPI4TxLTHnxjr1ohhQSseb8JpNttWIN09lxMmtMVm2z1zxpVHcv8zQ
	5/ng==
X-Gm-Message-State: AD7BkJIKT+zQ9gXraWNzxxA1Gv/XUwvkp02+vuO0kCL6JuauRbLkN8vKVLtj/lJP5wnP8r8nYMvR1f03Rc9lwg==
X-Received: by 10.194.249.42 with SMTP id yr10mr26663514wjc.12.1456930873589; 
	Wed, 02 Mar 2016 07:01:13 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 02 Mar 2016 15:01:03 +0000
Message-ID: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
Subject: Bugs and tasks for 2.02[~rc1]
To: The development of GRUB 2 <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>, 
	Peter Jones <pjones@redhat.com>, Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a11c287062ec8bb052d122715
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
X-List-Received-Date: Wed, 02 Mar 2016 15:01:22 -0000

--001a11c287062ec8bb052d122715
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I went through the list of bugs and created a shortlist of bugs
that need to be looked at for 2.02. I have marked them with plan_release_id
set to 2.02.
Statistics: [1]
Search (with loads of false positives unfortunately): [2]
Not every bug there is a release blocker, for some of them it just would be
nice to know status before releasing. Some of them are probably already
fixed.

Additionally I created a category "Hardware specific" [3]. Bugs there are
not release blockers but fixing them could benefit the release.

I would also appreciate if distros would tell which patches they would
carry if 2.02 was released as it is now. If some patches are in more than 1
distro we probably need to look into including them.

Please bring up any tasks that needs to be done in your opinion for 2.02
and not mentioned as separate thread with [2.02] in subject line.

I would like to come up with a complete list of 2.02 blockers in one week
time, so that we can have a reasonable timeline

[1]
https://savannah.gnu.org/bugs/reporting.php?group_id=3D68&field=3Dplan_rele=
ase_id
[2]
https://savannah.gnu.org/search/?type_of_search=3Dbugs&words=3Dplan_release=
_id+2.02&only_group_id=3D68&offset=3D0&max_rows=3D25#results
[3]
https://savannah.gnu.org/bugs/index.php?go_report=3DApply&group=3Dgrub&func=
=3Dbrowse&set=3Dcustom&msort=3D1&report_id=3D101&advsrch=3D1&status_id%5B%5=
D=3D1&resolution_id%5B%5D=3D0&submitted_by%5B%5D=3D0&assigned_to%5B%5D=3D0&=
category_id%5B%5D=3D0&bug_group_id%5B%5D=3D105&severity%5B%5D=3D0&priority%=
5B%5D=3D0&summary=3D&details=3D&sumORdet=3D0&history_search=3D0&history_fie=
ld=3D0&history_event=3Dmodified&history_date_dayfd=3D2&history_date_monthfd=
=3D3&history_date_yearfd=3D2016&chunksz=3D50&spamscore=3D5&boxoptionwanted=
=3D1#options

--001a11c287062ec8bb052d122715
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello, all. I went through the list of bugs and created a =
shortlist of bugs that need to be looked at for 2.02. I have marked them wi=
th plan_release_id set to 2.02.=C2=A0<div>Statistics: [1]</div><div>Search =
(with loads of false positives unfortunately): [2]<br></div><div>Not every =
bug there is a release blocker, for some of them it just would be nice to k=
now status before releasing. Some of them are probably already fixed.</div>=
<div><br></div><div>Additionally I created a category &quot;Hardware specif=
ic&quot; [3]. Bugs there are not release blockers but fixing them could ben=
efit the release.</div><div><br></div><div>I would also appreciate if distr=
os would tell which patches they would carry if 2.02 was released as it is =
now. If some patches are in more than 1 distro we probably need to look int=
o including them.=C2=A0</div><div><br></div><div>Please bring up any tasks =
that needs to be done in your opinion for 2.02 and not mentioned as separat=
e thread with [2.02] in subject line.</div><div><br></div><div>I would like=
 to come up with a complete list of 2.02 blockers in one week time, so that=
 we can have a reasonable timeline</div><div><br></div><div>[1] <a href=3D"=
https://savannah.gnu.org/bugs/reporting.php?group_id=3D68&amp;field=3Dplan_=
release_id">https://savannah.gnu.org/bugs/reporting.php?group_id=3D68&amp;f=
ield=3Dplan_release_id</a><br></div><div>[2] <a href=3D"https://savannah.gn=
u.org/search/?type_of_search=3Dbugs&amp;words=3Dplan_release_id+2.02&amp;on=
ly_group_id=3D68&amp;offset=3D0&amp;max_rows=3D25#results">https://savannah=
.gnu.org/search/?type_of_search=3Dbugs&amp;words=3Dplan_release_id+2.02&amp=
;only_group_id=3D68&amp;offset=3D0&amp;max_rows=3D25#results</a></div><div>=
[3] =C2=A0<a href=3D"https://savannah.gnu.org/bugs/index.php?go_report=3DAp=
ply&amp;group=3Dgrub&amp;func=3Dbrowse&amp;set=3Dcustom&amp;msort=3D1&amp;r=
eport_id=3D101&amp;advsrch=3D1&amp;status_id%5B%5D=3D1&amp;resolution_id%5B=
%5D=3D0&amp;submitted_by%5B%5D=3D0&amp;assigned_to%5B%5D=3D0&amp;category_i=
d%5B%5D=3D0&amp;bug_group_id%5B%5D=3D105&amp;severity%5B%5D=3D0&amp;priorit=
y%5B%5D=3D0&amp;summary=3D&amp;details=3D&amp;sumORdet=3D0&amp;history_sear=
ch=3D0&amp;history_field=3D0&amp;history_event=3Dmodified&amp;history_date_=
dayfd=3D2&amp;history_date_monthfd=3D3&amp;history_date_yearfd=3D2016&amp;c=
hunksz=3D50&amp;spamscore=3D5&amp;boxoptionwanted=3D1#options">https://sava=
nnah.gnu.org/bugs/index.php?go_report=3DApply&amp;group=3Dgrub&amp;func=3Db=
rowse&amp;set=3Dcustom&amp;msort=3D1&amp;report_id=3D101&amp;advsrch=3D1&am=
p;status_id%5B%5D=3D1&amp;resolution_id%5B%5D=3D0&amp;submitted_by%5B%5D=3D=
0&amp;assigned_to%5B%5D=3D0&amp;category_id%5B%5D=3D0&amp;bug_group_id%5B%5=
D=3D105&amp;severity%5B%5D=3D0&amp;priority%5B%5D=3D0&amp;summary=3D&amp;de=
tails=3D&amp;sumORdet=3D0&amp;history_search=3D0&amp;history_field=3D0&amp;=
history_event=3Dmodified&amp;history_date_dayfd=3D2&amp;history_date_monthf=
d=3D3&amp;history_date_yearfd=3D2016&amp;chunksz=3D50&amp;spamscore=3D5&amp=
;boxoptionwanted=3D1#options</a></div><div><br></div></div>

--001a11c287062ec8bb052d122715--

