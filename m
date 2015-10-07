Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zk6HF-0003SB-8H
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 04:10:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45747)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Zjwtq-00065Y-Sg
	for grub-devel@gnu.org; Wed, 07 Oct 2015 18:09:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Zjwtp-0004jE-W5
	for grub-devel@gnu.org; Wed, 07 Oct 2015 18:09:26 -0400
Received: from mail-io0-x22d.google.com ([2607:f8b0:4001:c06::22d]:32928)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1ZjwOV-0004Cz-Ke
	for grub-devel@gnu.org; Wed, 07 Oct 2015 17:37:04 -0400
Received: by iofh134 with SMTP id h134so37932865iof.0
	for <grub-devel@gnu.org>; Wed, 07 Oct 2015 14:36:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=3cKAOW11U9+BV9821gpm8LquvrmiBjwKqr/3y00NmzM=;
	b=HJqWOUTTTwyGDwIPBkcPcMyh1670gl6ER8Mi8Xoux8txpAm2XnF3UDj9wSMpzzTbTt
	i6ODaCiInoSkBgVWnkQJNrj1IOAwdFdqWVgYRqULSwQdXbWPv5HM6ghiPaYhnvIwkFz2
	XAzoWIhFMsFW45e5DEK+KyH4ZoUZwsM0EIxGHx8uVxcyvGiE8h8OzgG9OWPw9L08XHeH
	89vtXfiaDViB/74vV/HfHLxNUREHIc5G63spx/W3pxwO8tX5z2bPOby79IIzzmgl3Bd2
	S/FR2y8F0wZkTKwsaTvExxrv6BR1axIHWSM3NaVUwr1eTLSaCaE9CBSKuplT7+XkH2E5
	odHg==
MIME-Version: 1.0
X-Received: by 10.107.17.30 with SMTP id z30mr5357011ioi.97.1444253809479;
	Wed, 07 Oct 2015 14:36:49 -0700 (PDT)
Received: by 10.36.129.134 with HTTP; Wed, 7 Oct 2015 14:36:49 -0700 (PDT)
In-Reply-To: <56158B2B.6040205@gmail.com>
References: <56158B2B.6040205@gmail.com>
Date: Wed, 7 Oct 2015 17:36:49 -0400
Message-ID: <CAKCeAn99_1P6=PX_MjUGmfJmDgk_2_RB4BELeFDMsc75aNZH6Q@mail.gmail.com>
Subject: Re: GNU GRUB maintenance
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113f6c4a47990b05218a8be7
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c06::22d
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
X-List-Received-Date: Wed, 07 Oct 2015 22:09:28 -0000

--001a113f6c4a47990b05218a8be7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wednesday, October 7, 2015, Vladimir '=CF=86-coder/phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Hello, all. I'm sorry for not being available to do enough maintenance
> for GRUB in last time but I was overbooked. Yet there is a good news. At
> Google there is a 20% project and GRUB has been approved as 20% project
> for me. The goal is to have 2.02 released before the end of this year.
> Other than the raw lack of time there is another issue which makes
> maintenance difficult: inefficient VCS. It requires me or someone with
> privileges manually copy the patch. What other systems would be ok? It
> obviously has to be a free software and hosted on free software-friendly
> hosting. It also has to have an efficient 1-click merge (so that someone
> with privileges can get any patch submitted to the system merged in
> couple of clicks).



I know that git is pretty popular...

--001a113f6c4a47990b05218a8be7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Wednesday, October 7, 2015, Vladimir &#39;=CF=86-coder/phcoder&#=
39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</=
a>&gt; wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">Hello, all. I&#39;m sorry f=
or not being available to do enough maintenance<br>
for GRUB in last time but I was overbooked. Yet there is a good news. At<br=
>
Google there is a 20% project and GRUB has been approved as 20% project<br>
for me. The goal is to have 2.02 released before the end of this year.<br>
Other than the raw lack of time there is another issue which makes<br>
maintenance difficult: inefficient VCS. It requires me or someone with<br>
privileges manually copy the patch. What other systems would be ok? It<br>
obviously has to be a free software and hosted on free software-friendly<br=
>
hosting. It also has to have an efficient 1-click merge (so that someone<br=
>
with privileges can get any patch submitted to the system merged in<br>
couple of clicks).</blockquote><div><br></div><div><br></div><div>I know th=
at git is pretty popular...=C2=A0</div>

--001a113f6c4a47990b05218a8be7--

