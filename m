Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8oeQ-0004Bb-Sd
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 23:48:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8oeO-00048V-C1
	for grub-devel@gnu.org; Tue, 17 Jun 2008 23:48:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8oeM-00046h-OM
	for grub-devel@gnu.org; Tue, 17 Jun 2008 23:47:59 -0400
Received: from [199.232.76.173] (port=35986 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8oeM-00046d-Hm
	for grub-devel@gnu.org; Tue, 17 Jun 2008 23:47:58 -0400
Received: from ug-out-1314.google.com ([66.249.92.169]:37253)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1K8oeK-0004sU-76
	for grub-devel@gnu.org; Tue, 17 Jun 2008 23:47:56 -0400
Received: by ug-out-1314.google.com with SMTP id l31so721453ugc.48
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 20:47:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=zRi3lHfuhmPqDYfF8c/m0o90bl7ebiwBPI0Q+nxvt5o=;
	b=L+mLRhCBtUzuOEyPNDVpAzKQi7w9KuW5eLvscSGEdz+FrnQB4b5umHQSRiuvbcHcKr
	u9F8EbOiqldBuRzzITolevZXx2NK3tn8aDHNyCJbIKnD6VjXxODBYW8RZOf+lTjWedMp
	lQTL52YWVJCn55b6XjynidrJBuxpuTBDDp6Lc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=bIjDiDm+16l7N6aq5UfXSNiM5Ik1FKHMd5iXa0Bob0FmmheYQ1DCbRwmgVd/aMNSxn
	CEi8raer7eHUHN17py92LSzxQ/BQz8q5bMK9Fy8ZfQfgDp5AIIrzIWjcY0mMjYHHlqXT
	gb/W6XG76lsw7sg3D2qOH8j0tTEMRZBYi/N/k=
Received: by 10.210.122.5 with SMTP id u5mr40507ebc.73.1213760875438;
	Tue, 17 Jun 2008 20:47:55 -0700 (PDT)
Received: from ?192.168.1.101? ( [213.37.137.93])
	by mx.google.com with ESMTPS id c24sm12295509ika.4.2008.06.17.20.47.53
	(version=SSLv3 cipher=RC4-MD5); Tue, 17 Jun 2008 20:47:54 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806171035j60abc0cesd5be7f44a765542f@mail.gmail.com>
References: <20080615174819.GA3506@thorin> <1213618146.6330.6.camel@localhost>
	<ca0f59980806160537k2f0f9171je3c70250f255b811@mail.gmail.com>
	<20080616213116.GC6108@thorin>
	<ca0f59980806161903y63a30b6m7e56da1fd367bfb3@mail.gmail.com>
	<1213670869.6330.12.camel@localhost>
	<ca0f59980806162006ocace82cw47f264945d56bc22@mail.gmail.com>
	<1213713543.6330.24.camel@localhost>
	<ca0f59980806170752i1a809977qf0053f112ec4e780@mail.gmail.com>
	<1213723385.6330.35.camel@localhost>
	<ca0f59980806171035j60abc0cesd5be7f44a765542f@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-iHFfT3mRt/lBRL7JjNC6"
Date: Wed, 18 Jun 2008 05:48:35 +0200
Message-Id: <1213760915.6330.67.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Wed, 18 Jun 2008 03:48:01 -0000


--=-iHFfT3mRt/lBRL7JjNC6
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Huge Oops!! Please forget my last, grandiloquent post about my
"investigation": it did not cross my mind that core.img was _already_
compressed with LZO, so the results are not fair to it. I will repeat
the test tomorrow with what could be a pseudo pre-compression core image
consisting of kernel.img, pc.mod, fshelp.mod and ext2.mod cat'ed
together, which should be similar enough to what grub-mkimage does.
Sorry for making everybody waste time (once again) due to my
short-sightedness... The worst part is that I digitally signed the last
message, so I cannot even deny I wrote it :-(

--=-iHFfT3mRt/lBRL7JjNC6
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASFiFk6Sl+Fbdeo72AQIT6xAAhifYAxRY6nTY5ZkQ4Dz9yE2ouc7fCqj5
MgsX1xC089jZtS9rc+GagRbie8CA0Lyp6mowFB3oqkaQ58RrAYTQP7GhLpiSp+2v
8S5qjKbi+Vf8ppgLvz2xgApJYROYNjoyl2f/Ftrqk4bLZuatjR+/INL5ZeBEStrX
LnuTBRmn5XSY6MyEh5LyubVwxReaFNwEDrPANk2lj1ot04M7/y1MV7upZMSkwB2+
TDxIsGf57W1CfCqJcp9p0MgnQ1q9dtJfvm1n6ESW+1o2fSxEhbo1JfwG1kL8tJar
1zBAsB15yidDfzECtuTvYRmYVmV/fP1tbqcsaCoJTh5R2xLW4tfzujlRTbKoDD6v
du+zpDPI/z5qeEzrN0zioFDHt6mfq63eCE8z6+N9T9jAESIs3oPN67kMIkXjMcsI
FbUn1avOtYCfFiw6CSpF8hHzEQrq81/+DrIbO3punppDQQGALkTjWxBtbpRN7Jop
BmLu3yW/t1fG6xPADHR5yPjfyHEodEOUAybUdu5ncUwh7ZLoLPwpWp74Jo7soA/f
QBbsdAZFyqbIuqWWKfwMCbw/6xKMuCHQAYifw2jly+Ut2merCbmkhdCZ+n/C48nW
L8zwcAnKXfdClOvCyRANvvbwWyO2RrxjC2usPGqyOwfR6WBPT7U2EHo99Yo6fXiW
AJAWXwz6/DY=
=TwV1
-----END PGP SIGNATURE-----

--=-iHFfT3mRt/lBRL7JjNC6--



