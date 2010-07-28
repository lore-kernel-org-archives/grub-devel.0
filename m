Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oe8el-0003xN-55
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 11:34:55 -0400
Received: from [140.186.70.92] (port=39070 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oe8ei-0003x9-Kv
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:34:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Oe8eh-0000uy-Kl
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:34:52 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:59352)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Oe8eh-0000uc-DQ
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:34:51 -0400
Received: by wwb31 with SMTP id 31so1943313wwb.30
	for <grub-devel@gnu.org>; Wed, 28 Jul 2010 08:34:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=QODywcCN9sRM3kdeqK8EjVuCLHz2rIZ2Rsx3DF8WcYE=;
	b=ukLG60uZ9xFJH/IpdUqO/IZ42vsZ2WzNBnx0jA9UKVEZQV6zdYa39NNf+p2AEyrPvi
	Ji3FyyMUwTbEMHxaUuz8zbPMWWQCF4KbgdvGB8QOgtCbtfw8dvbVVxZYOAKTPCOT2Ach
	T7bq29RWWSvvORbfmbVRFZa75wLVmuBB0CUEA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=ALul1W+NfRYd16go5RviUe3p01ep8kpw9/2fpBMXCpBaR1vCHedFhbgM7ebOy3Bnv7
	oVJAsoVQSEykLDR8EINbNbpzdZeAxuztoHg4UtpHOdrQTwSAPMT/sObdCr16bW6fL1MA
	HvuIVjbChA2QN83XdirQkqyfU07HdHjWLGiF8=
MIME-Version: 1.0
Received: by 10.227.129.4 with SMTP id m4mr10795705wbs.123.1280331290419; Wed, 
	28 Jul 2010 08:34:50 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Wed, 28 Jul 2010 08:34:50 -0700 (PDT)
In-Reply-To: <AANLkTim9L7Oa9VNCq2ANP6UP2eoDSL1hEq4adTO2KPFD@mail.gmail.com>
References: <AANLkTim9L7Oa9VNCq2ANP6UP2eoDSL1hEq4adTO2KPFD@mail.gmail.com>
Date: Wed, 28 Jul 2010 17:34:50 +0200
X-Google-Sender-Auth: 4CrLeLypaPA2AjB-0sfE9wGRX_Q
Message-ID: <AANLkTi=Pq+OKABfoRgsPTFunei389SUH1946MJTTPZws@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: libzfs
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
X-List-Received-Date: Wed, 28 Jul 2010 15:34:54 -0000

2010/7/28, Tuco <tuco.xyz@gmail.com>:
> I was already on this. I made some progress and have libzfs now,
> expect zpool/zfs to follow soon. Here is my patch if you want to build
> libzfs yourself:
> http://bugs.debian.org/cgi-bin/bugreport.cgi?msg=5;filename=libzfs.diff;att=1;bug=590639

Very nice. Thanks.

