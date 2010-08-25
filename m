Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OoDyW-000341-IO
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2010 07:17:00 -0400
Received: from [140.186.70.92] (port=56021 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OoDyU-00033i-8L
	for grub-devel@gnu.org; Wed, 25 Aug 2010 07:16:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OoDyR-0008T9-I6
	for grub-devel@gnu.org; Wed, 25 Aug 2010 07:16:58 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:36075)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OoDyR-0008Sm-Dn
	for grub-devel@gnu.org; Wed, 25 Aug 2010 07:16:55 -0400
Received: by ewy28 with SMTP id 28so161836ewy.0
	for <grub-devel@gnu.org>; Wed, 25 Aug 2010 04:16:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=hWgSsOhm+jFq3Rdcq2HEHOApfeE21CIng7Jxu0qpJ1w=;
	b=vRqSOWItdzo6BvCMR5b/UCbmutbUKB6rM11wwjAFV21CmZ7tzCkotRAXqZjuD1U8Yd
	OzKHFnPtw1M5q4m/hbhcR4CiNDywgHF4i982hjyEMfmaYO+pKFRK9QZP2FVvjV6a0URh
	b7vW7a1JI/U/0W5NR0AHn5pYbaLMtPXbCgQwg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wPVdgALPsLoL7vbOte8y1YnHvI5IomtWvry3KPfePYTf+7HSUgIwJpCUuDG0tnBfVN
	w3PJvnnEwKPDMLWwqIH6xY/626jMO25OjEdd6p9FoefrNO0sMZ0KAVUroM5eKcEmJbBr
	IpZrbJe1qesJ4Agj3iDu9jbUerzWCFJMXWGJI=
MIME-Version: 1.0
Received: by 10.213.114.67 with SMTP id d3mr6610502ebq.73.1282735014502; Wed,
	25 Aug 2010 04:16:54 -0700 (PDT)
Received: by 10.14.119.144 with HTTP; Wed, 25 Aug 2010 04:16:54 -0700 (PDT)
In-Reply-To: <4C74ED04.9010803@gmail.com>
References: <AANLkTikW7coGtgpVr+GeWH3arJ1qkutqPDrXM3OXcMqB@mail.gmail.com>
	<4C74ED04.9010803@gmail.com>
Date: Wed, 25 Aug 2010 16:46:54 +0530
Message-ID: <AANLkTi=EZSme2g3iO75cVwcZqxpqWZwnjrugYxkvRbxo@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix for echo command on unrecognized options
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Aug 2010 11:16:59 -0000

2010/8/25 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> This patch parses options manually but still fails to replicate the
> 'echo' behaviour.
> 1) echo erere -n outputs "erere -n"

That is how echo in BASH seems to perform.  Attached testcase has this
case included.




--=20
bvk.chaitanya

