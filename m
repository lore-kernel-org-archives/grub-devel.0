Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dD5xC-0000ry-C1
	for mharc-grub-devel@gnu.org; Tue, 23 May 2017 05:18:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42170)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <polmarcetsarda@gmail.com>) id 1dD5x9-0000qz-O5
	for grub-devel@gnu.org; Tue, 23 May 2017 05:18:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <polmarcetsarda@gmail.com>) id 1dD5x8-0005r0-To
	for grub-devel@gnu.org; Tue, 23 May 2017 05:18:07 -0400
Received: from mail-io0-x235.google.com ([2607:f8b0:4001:c06::235]:34968)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <polmarcetsarda@gmail.com>)
	id 1dD5x8-0005qR-PX
	for grub-devel@gnu.org; Tue, 23 May 2017 05:18:06 -0400
Received: by mail-io0-x235.google.com with SMTP id f102so92797983ioi.2
	for <grub-devel@gnu.org>; Tue, 23 May 2017 02:18:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=QO+tijK4+LWCgJ6kVcCRUq4MFbeCSAJ4Sq/nAXk+jik=;
	b=QTrCXo2UvtEyPSpVhrzrNSLSXLZ1lBTVkyKPYe/RshMjxuAdB0nC+g9GOquE9YyhpH
	XGtCdQw0YZTS+aUl3XPSEXrr4PxUg3IJWFOk12znQvlG3jl6UBDYX6+kaQ3qzfHV0A2I
	GlKZHZU0I6SUAX3hrty0n4jWkll2fpvLqb3CcyB5QFpVU1sOA8AnBVXmxsivwCdYJuDE
	0INNoHDeeznXc0zrhCUmKYzcKIGqpxdoKw7wNHDiG57bJoplL/1sTZz+gb56apkzrXsm
	kcqXzVf52AgB+eD2JXGoE6qjRiA1T69qwGJ/GRMaD+Ml8Lxf6IqbXo2ugBeCHOk178Cl
	Qt2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=QO+tijK4+LWCgJ6kVcCRUq4MFbeCSAJ4Sq/nAXk+jik=;
	b=dy0+WXemmbO07/svCFqOYoY8XdROwQTBSTKW0EQSgoNGbB0xGJD80uHRKMNXW2at53
	rUq5SiO0InH+//PaMgtktqZnPFT61y16uCREDwxExoWdLadCrYjEmt0qxjK8VdrsCBRZ
	Y6arCLY/kVeX/+BuCM5qlwXc+jj9v9zSVpGe+giDL9j0itiBlbluaPUgYYpEFx3mrTUz
	ZKtoWP2LKVyNUpGg5uJ34NY4z+98Zm1QNOXODciwjAhNY1GsuxNcyBMu7iUzKWMOyZnu
	e6/i6752GeJNKkbhtaK/P5OrstxPIfDXy5CScoDLNeazx50TjOeDWsRdKdumh5e2IRMo
	uMTg==
X-Gm-Message-State: AODbwcCCNa3/dPx/GeGbVKYaXVihgBLyrINgp9g7lol19KyXqJFJP8YI
	XS3zQsDdhOvBDbezSj/BYrTci+qXoQ==
X-Received: by 10.107.185.10 with SMTP id j10mr29219129iof.3.1495531085836;
	Tue, 23 May 2017 02:18:05 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.107.135.142 with HTTP; Tue, 23 May 2017 02:18:05 -0700 (PDT)
Received: by 10.107.135.142 with HTTP; Tue, 23 May 2017 02:18:05 -0700 (PDT)
In-Reply-To: <CAOv0b7nKyQgwcek0LWsGfaxxKLNoZm5ADw=jx7acB+ytDi2rvA@mail.gmail.com>
References: <CAOv0b7mgZT0jWyVdsiWyB6huFNSS7oX=JaHBwat_y72fY0giZQ@mail.gmail.com>
	<CAOv0b7=Y+QcTnyk1RSdHH-AViDsBVOXuPpPPEtVGPk7B6mjb8A@mail.gmail.com>
	<CAOv0b7mzxgEKUQ-DNRNzMvkWLBpJC-N8NytzbCd6-VfdJNaO5g@mail.gmail.com>
	<CAOv0b7=gFq=OMCc26bH2rU8vksdfz=UWrfS4ouT5sZHNCCB3Yw@mail.gmail.com>
	<CAOv0b7=qzZTxsDRamL0WZ4zgSE19WQcwNay8EDyCGxgOM=69zw@mail.gmail.com>
	<CAOv0b7ki1pit5HXHDnt3+JD_N-sqFETcoj6_4=K2C7+p6M6sdw@mail.gmail.com>
	<CAOv0b7nRdsG3Jo8qmWPBS00x_Yo1K6oSL+9Mga8svzEftQw38Q@mail.gmail.com>
	<CAOv0b7=jzD3XrmrbVCE=DHiPw6EPoPGVhsvRiY=s4Rx=GTPNzw@mail.gmail.com>
	<CAOv0b7k2PKmGuj3Tno0L8pyG-80jwAR1afw4=+hnx89eSCPdLA@mail.gmail.com>
	<CAOv0b7nMgs6Rckf9Cu7Vm0Eh1mHVVy1C=87ETE3ObLZO5KkFnQ@mail.gmail.com>
	<CAOv0b7k3vojft09vnwy59BOPyh+WN2zLDL_OK3u4GP0xqmSWcg@mail.gmail.com>
	<CAOv0b7ninTJ4v=p=45dv52zG-L-nRs5oriu5WiJeJqH2K6k6Sg@mail.gmail.com>
	<CAOv0b7moEWmK2P7z9DKjG-C_GZYZdjZ8jRZY=AifCsqT8pxxbQ@mail.gmail.com>
	<CAOv0b7nKyQgwcek0LWsGfaxxKLNoZm5ADw=jx7acB+ytDi2rvA@mail.gmail.com>
From: Pol Destroyerrocket <polmarcetsarda@gmail.com>
Date: Tue, 23 May 2017 11:18:05 +0200
Message-ID: <CAOv0b7mLCjnpnx3Q+NWRn5-5av6cPh5yOBs1PwRywY2Lg0g4fA@mail.gmail.com>
Subject: Adding spoken lenguages to the menu
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="94eb2c06f5c61f47b605502d7796"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::235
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
X-List-Received-Date: Tue, 23 May 2017 09:18:09 -0000

--94eb2c06f5c61f47b605502d7796
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi everyone who's taking the time to read this.

First I should say that this is just an idea and I haven't read the whole
code yet

The idea is to add a option to grub.cfg to select a language (default
English USA) to change the text displayed on the default menu.

I will start working=E2=80=8B actively on it when summer arrives, because I=
'm a
student without any time for projects during the year.

Any kind of help, documentation or advice will be appreciated=E2=80=8B!

Thank you for your time!

Pol M.

--94eb2c06f5c61f47b605502d7796
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi everyone who&#39;s taking the time to read this.<div d=
ir=3D"auto"><br></div><div dir=3D"auto">First I should say that this is jus=
t an idea and I haven&#39;t read the whole code yet</div><div dir=3D"auto">=
<br></div><div dir=3D"auto">The idea is to add a option to grub.cfg to sele=
ct a language (default English USA) to change the text displayed on the def=
ault menu.</div><div dir=3D"auto"><br></div><div dir=3D"auto">I will start =
working=E2=80=8B actively on it when summer arrives, because I&#39;m a stud=
ent without any time for projects during the year.</div><div dir=3D"auto"><=
br></div><div dir=3D"auto">Any kind of help, documentation or advice will b=
e appreciated=E2=80=8B!</div><div dir=3D"auto"><br></div><div dir=3D"auto">=
Thank you for your time!</div><div dir=3D"auto"><br></div><div dir=3D"auto"=
>Pol M.</div></div>

--94eb2c06f5c61f47b605502d7796--

