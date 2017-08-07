Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1delrp-0000dX-AM
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 13:31:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46738)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1delrj-0000VP-Dl
	for grub-devel@gnu.org; Mon, 07 Aug 2017 13:31:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1delre-0005Oi-Fy
	for grub-devel@gnu.org; Mon, 07 Aug 2017 13:30:55 -0400
Received: from mail-yw0-x229.google.com ([2607:f8b0:4002:c05::229]:35214)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1delre-0005O8-B9
	for grub-devel@gnu.org; Mon, 07 Aug 2017 13:30:50 -0400
Received: by mail-yw0-x229.google.com with SMTP id l82so6901631ywc.2
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 10:30:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=6Gy7MoY0ydfJhQ5RvBIg0Ev7AxRjJ/iNlItf7+ZfUNA=;
	b=XYtNNqiNODr2r/QjyXFhWGDxl2czK0I3uXJqvp9m6gU7y14HiHpVZmaeGNTnYPmD7C
	J9SgoZ4ZFDoftwxQHWWAxYwDYZY/+fcaBaD69GlU2XxpDUXFBorOOAoTf0txMPSLzlcW
	Tv9AT3BArQ4Pom8zDOB9IgLniMkrNb33Gi8U/JvMbVeWOvD+LVHS0W7PLr5EvC98TIcy
	jfUtJIt5B0EGf0mV5ldEKBDdJakAcLW5AQiFEdcWP/HmVTCzhV1KxGWFJRla+SojtRPV
	IPjgyrUyVddeCCJ3Q2ZXU20W4dJZ/LmaLNVjYYlvD4Ot+bwKgSSyUeFewh9EiSd/EKuD
	cf+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=6Gy7MoY0ydfJhQ5RvBIg0Ev7AxRjJ/iNlItf7+ZfUNA=;
	b=rFRPm8Dim5Ao3RVUs9DKErUYmcnuXi1lK0RrlYDUlZIU33e5D7B+l5OdyKYdiAD/Rg
	1fbo/hMNbjvMUjoTDya8K5VdZJpOmYPkUSgCGE+5MeR61FcPrauode2TNMyBazOchJtj
	IqndRUUTbla4dksuifGfJZUG3Zw7KgiKgLBh6B39/sixVL0GbdSOg1uctzgEFN/nJeUk
	HufEcVrobHae8DnUtWkDl2uPYtjUEN+2bTrx5ZOJCoZ42QqWVY89YE52g3/II3fDmxYo
	ziA2RJ78mgAFr4coEGwh5Ykkr5zsH+C1bU+nThl8oPneIcto56jLm3ZU+3r+++v9O4di
	ljRg==
X-Gm-Message-State: AHYfb5jd7/Q5CrGqVLvq0owKkn0ireWyAGxmTSxB2okry/7B4UzxlIz2
	Xk1uNkp9YziIhqd1pr0ukxU6E9YAEVRV
X-Received: by 10.129.78.137 with SMTP id c131mr1072755ywb.464.1502127049467; 
	Mon, 07 Aug 2017 10:30:49 -0700 (PDT)
MIME-Version: 1.0
References: <c17e6c33-ca28-de38-8832-c5c46a728bb8@akeo.ie>
	<CAEaD8JNuP3ffwpMT=Mci5f8DLuHOcpan7kfZYNOPiB+NmxYByg@mail.gmail.com>
	<8f56659d-5e0e-cc9e-dccd-6cd9b166e415@akeo.ie>
In-Reply-To: <8f56659d-5e0e-cc9e-dccd-6cd9b166e415@akeo.ie>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 17:30:39 +0000
Message-ID: <CAEaD8JNneYVnNLXmHye=sQEPGGGUTuea7y9XjLhNzUGOH72yLA@mail.gmail.com>
Subject: Re: [PATCHv2 3/3] io: add a GRUB_GZ prefix to gzio specific defines
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a114dc0ee310ae005562d3577"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::229
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Aug 2017 17:31:00 -0000

--001a114dc0ee310ae005562d3577
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Committed

Le Mon, Aug 7, 2017 =C3=A0 6:23 PM, Pete Batard <pete@akeo.ie> a =C3=A9crit=
 :

> As requested, this new proposal uses GRUB_GZ_ instead of GZ_ as the new
> prefix.
>
> Regards,
>
> /Pete
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114dc0ee310ae005562d3577
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Committed</div><br><div class=3D"gmail_quote"><div dir=3D"=
ltr">Le=C2=A0Mon, Aug 7, 2017 =C3=A0=C2=A06:23 PM, Pete Batard &lt;<a href=
=3D"mailto:pete@akeo.ie">pete@akeo.ie</a>&gt; a =C3=A9crit=C2=A0:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">As requested, this new proposal uses GRUB_GZ=
_ instead of GZ_ as the new<br>
prefix.<br>
<br>
Regards,<br>
<br>
/Pete<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114dc0ee310ae005562d3577--

