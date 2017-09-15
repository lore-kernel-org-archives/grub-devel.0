Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dstfg-0005E6-G4
	for mharc-grub-devel@gnu.org; Fri, 15 Sep 2017 12:40:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43966)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <peter.volkov@gmail.com>) id 1dstfd-0005C2-Uc
	for grub-devel@gnu.org; Fri, 15 Sep 2017 12:40:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <peter.volkov@gmail.com>) id 1dstfc-0007aB-O1
	for grub-devel@gnu.org; Fri, 15 Sep 2017 12:40:49 -0400
Received: from mail-io0-x22b.google.com ([2607:f8b0:4001:c06::22b]:51387)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <peter.volkov@gmail.com>)
	id 1dstfc-0007ZL-CC
	for grub-devel@gnu.org; Fri, 15 Sep 2017 12:40:48 -0400
Received: by mail-io0-x22b.google.com with SMTP id l15so9770076iol.8
	for <grub-devel@gnu.org>; Fri, 15 Sep 2017 09:40:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=/8JHVttgopgY355xq6QZUVIxOFQUOWqv90+/C+0cTfI=;
	b=kpx/PbuJA5QWPr8HCrGBIvL/+HL3KzZp6Ntp28FVv4ZeyveaSNMgluMIEgcxSJp5LV
	SE/EytiHJY8y7ewKrVv0C4uka908H+asLmoirIMd3vlrce6+vRVRNf0Xi0ZGp35sTDwE
	K75Mp5cnKIKDtQ7/gW6yfUj9TG0km97gygYkBFw2rkSQCxOAZVeNf7FRwOk/JpxBlrC6
	T+NKnXgv4jg1ilUOdK2h81EQbKpkAOJEHZ7Qqh+8ABoTU6qDrulYNh8OjHr293JT1PSm
	lrhhXr2lFqrgXNQXTTmEgXaYjah4PD4v+1nk5+OffxvqVwbVgkObnoxVdy13Hnf/yfMF
	cWEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=/8JHVttgopgY355xq6QZUVIxOFQUOWqv90+/C+0cTfI=;
	b=Z7qRIMFF1pLqw1DW+RfjRqZ9yAenE5PksxILsf/YQ86v7oyNxQzgQ3AnxxVL/FfB8R
	D4eKhAYOqvhlajMseVGGguXqQijQwpuq0GMbdTsrVqCRbL/QQzcvRFDhGqeSR1j1fF2y
	lqgTKIEudXUzdkjp5+MHAab/lz9F4rgYU1d4z0ZzzbYAFDjoXyrDXutwnibrXe0/d34A
	NmWGrvqP9uFANLPxTCGIXtNR8e3VvJQLtTStVlOQEG1mJThPPPrcdMcNmEcwDLZX1xMu
	Tj16XgOq0eQA8pXc/4u/GqVcBH0C8kbsiu+m5FZ74WCEHdOrIptx8Q/J70ytBKuYXPCt
	6pEg==
X-Gm-Message-State: AHPjjUgQ0fwN6rf82L4y+1xOSytQ8NMSIrsb1HvF0BNH+0Z5T349qbzm
	tp3cUvv3Fz90v7yDj4XA6D8Lk3n4RHEhxfQDqTlX6A==
X-Google-Smtp-Source: AOwi7QB9+HQK/YLsDUkRIDr1f9CUnWWzefaJ4xnBwJp6gi1ewlDZlFY1AWvWTv1Wr1BinsGTeaQUY+AsW+SuE8CoffM=
X-Received: by 10.202.170.144 with SMTP id t138mr14307144oie.11.1505493645807; 
	Fri, 15 Sep 2017 09:40:45 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.168.167.207 with HTTP; Fri, 15 Sep 2017 09:40:25 -0700 (PDT)
From: Peter Volkov <peter.volkov@gmail.com>
Date: Fri, 15 Sep 2017 19:40:25 +0300
Message-ID: <CAE+k_g+1zkKUpXKr+afJrqaZ=H3t89EbEwiDLksXdiUnPLoy-A@mail.gmail.com>
Subject: grub2 is http protocol known to be slow?
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="001a113c45d2f855cf05593d0d80"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::22b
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
X-List-Received-Date: Fri, 15 Sep 2017 16:40:51 -0000

--001a113c45d2f855cf05593d0d80
Content-Type: text/plain; charset="UTF-8"

Hi! We've tried to use network boot loading kernel and initramfs with http
but we found this to be terribly slow. Our ~400Mb initramfs was loaded more
then hour on 10Gbit/s network!

Googling around best I found was this redhat notice:
https://access.redhat.com/solutions/1262653 (Installing RHEL 7 with GRUB2
HTTP is very slow or timeouts.) Although it is written there that: "It's a
known issue that in heavy network traffic. The GRUB2 HTTP protocol is very
slow and risks timeout failures.", I failed to find any bugreport on that.
The best I found is the following bug report: http://savannah.gnu.org/bugs/?
49531 but as far as I understand this should not cause such dramatic
slowdown in single http connection.

So is this really known? What causes this? Are there any workarounds?

Relevant part of our configuration:

insmod http
set root='(http)'
menuentry 'Gentoo Linux' {
        linux /kernel
        initrd /initramfs
}

--
Peter.

--001a113c45d2f855cf05593d0d80
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi! We&#39;ve tried to use network boot loading kerne=
l and initramfs=20
with http but we found this to be terribly slow. Our ~400Mb initramfs=20
was loaded more then hour on 10Gbit/s network!</div><div><br></div><div>Goo=
gling around best I found was this redhat notice: <a href=3D"https://access=
.redhat.com/solutions/1262653" target=3D"_blank">https://access.redhat.com/=
<wbr>solutions/1262653</a>
 (Installing RHEL 7 with GRUB2 HTTP is very slow or timeouts.) Although=20
it is written there that: &quot;It&#39;s a known issue that in heavy networ=
k=20
traffic.  The GRUB2 HTTP protocol is very slow and risks timeout=20
failures.&quot;, I failed to find any bugreport on that. The best I found i=
s=20
the following bug report: <a href=3D"http://savannah.gnu.org/bugs/?49531" t=
arget=3D"_blank">http://savannah.gnu.org/bugs/?<wbr>49531</a> but as far as=
 I understand this should not cause such dramatic slowdown in single http c=
onnection.</div><div><br></div>So is this really known? What causes this? A=
re there any workarounds?<br><div><div class=3D"gmail-m_2973675237035864755=
gmail_signature"><br></div><div class=3D"gmail-m_2973675237035864755gmail_s=
ignature">Relevant part of our configuration:</div><div class=3D"gmail-m_29=
73675237035864755gmail_signature"><br></div><div class=3D"gmail-m_297367523=
7035864755gmail_signature">insmod http<br></div><div class=3D"gmail-m_29736=
75237035864755gmail_signature">set root=3D&#39;(http)&#39;</div><div class=
=3D"gmail-m_2973675237035864755gmail_signature">menuentry &#39;Gentoo Linux=
&#39; {<br></div><div class=3D"gmail-m_2973675237035864755gmail_signature">=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 linux /kernel<br>=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 initrd /initramfs</div><div class=3D"gmail-m_29=
73675237035864755gmail_signature">}</div></div><div><div class=3D"gmail-m_-=
5455896824483087866gmail_signature"><br>--<br>Peter.</div></div>
</div>

--001a113c45d2f855cf05593d0d80--

