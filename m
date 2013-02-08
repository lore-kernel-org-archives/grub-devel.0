Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U3rZm-0003sz-HU
	for mharc-grub-devel@gnu.org; Fri, 08 Feb 2013 12:17:26 -0500
Received: from eggs.gnu.org ([208.118.235.92]:50648)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U3rZj-0003qC-80
	for grub-devel@gnu.org; Fri, 08 Feb 2013 12:17:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U3rZh-0007ZG-US
	for grub-devel@gnu.org; Fri, 08 Feb 2013 12:17:23 -0500
Received: from mail-ee0-f45.google.com ([74.125.83.45]:48144)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U3rZh-0007Yz-OF
	for grub-devel@gnu.org; Fri, 08 Feb 2013 12:17:21 -0500
Received: by mail-ee0-f45.google.com with SMTP id b57so2123804eek.4
	for <grub-devel@gnu.org>; Fri, 08 Feb 2013 09:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=GpHqNAxYEhO01dYQbzYj+/swbdYaYZdP82zt3sF1SYY=;
	b=HbzqhoGoO0ua/Mdkw9mUtgoXtgonpXbpRYkYnOuPdwD79+/Etv6j3M59jmSuNxfgUd
	JyGWdp+DxMVi9oTBDoHfLcHN1JgO9o20Pi1D+1bSu0iAggtvWjcENGj2E+H+Liqp+wAp
	75HkgQoLwqyAVI0ZwG09TOJYwfWlLhxSAFCTdniz0n3VjqM7GKaOHmhZXdO915dDzc1h
	7lJqc5Eo+LAu14SURPMtnF2JDlXDmuwnJJvjpWtF9hFjT3ehhOFPR9iJj2k6+BTK+Aw6
	tgvkWUrszCOUh7rjYk+5VZERuFz4j18bihH5ZvXDz1Cb46pkE16TGckDdKhHwN6vXj14
	o3vw==
MIME-Version: 1.0
X-Received: by 10.14.202.197 with SMTP id d45mr18234489eeo.1.1360343840776;
	Fri, 08 Feb 2013 09:17:20 -0800 (PST)
Received: by 10.223.80.10 with HTTP; Fri, 8 Feb 2013 09:17:20 -0800 (PST)
Received: by 10.223.80.10 with HTTP; Fri, 8 Feb 2013 09:17:20 -0800 (PST)
In-Reply-To: <CAEaD8JPvEzCy=msDCzezzAn25Nc-n6cLfSTU2Jao1z2MS3UbmA@mail.gmail.com>
References: <51138645.4050405@ts.fujitsu.com>
	<CAEaD8JPvEzCy=msDCzezzAn25Nc-n6cLfSTU2Jao1z2MS3UbmA@mail.gmail.com>
Date: Fri, 8 Feb 2013 18:17:20 +0100
Message-ID: <CAEaD8JNAY8jkmVR4ANDpJ4NAr4JMpSjuz=MG-8aa+EXQ7Qz9Lg@mail.gmail.com>
Subject: Re: GRUB and the risk of block list corruption in extX
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b343b0666e32a04d539bbcd
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.45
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
X-List-Received-Date: Fri, 08 Feb 2013 17:17:25 -0000

--047d7b343b0666e32a04d539bbcd
Content-Type: text/plain; charset=ISO-8859-1

This is not a complete answer but one of my problems is that such requests
don't even suply any kind of reason to go into such installs. We nerd to
consider usecases before even considering using an approach which is known
for some pretty serious problems. Will answer in more details later.
On Feb 7, 2013 11:47 AM, "Martin Wilck" <martin.wilck@ts.fujitsu.com> wrote:

--047d7b343b0666e32a04d539bbcd
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>This is not a complete answer but one of my problems is that such reques=
ts don&#39;t even suply any kind of reason to go into such installs. We ner=
d to consider usecases before even considering using an approach which is k=
nown for some pretty serious problems. Will answer in more details later.</=
p>

<div class=3D"gmail_quote">On Feb 7, 2013 11:47 AM, &quot;Martin Wilck&quot=
; &lt;<a href=3D"mailto:martin.wilck@ts.fujitsu.com">martin.wilck@ts.fujits=
u.com</a>&gt; wrote:<br type=3D"attribution"></div>

--047d7b343b0666e32a04d539bbcd--

