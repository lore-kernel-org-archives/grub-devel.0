Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZO4h-0000Jb-2y
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:57:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZO4d-0000IM-LX
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:57:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZO4Y-0000FW-F1
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:57:26 -0400
Received: from [199.232.76.173] (port=36113 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZO4Y-0000FJ-55
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:57:22 -0400
Received: from mx20.gnu.org ([199.232.41.8]:59423)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bakshi12@gmail.com>) id 1MZO4X-0003Al-Lt
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:57:21 -0400
Received: from wa-out-1112.google.com ([209.85.146.183])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MZO4W-0003PR-U8
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:57:21 -0400
Received: by wa-out-1112.google.com with SMTP id n7so340797wag.26
	for <grub-devel@gnu.org>; Fri, 07 Aug 2009 04:57:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=RuP1RrDSVULLZ3vyhSyoatCBbRm8C5N7OEizEQdIrNM=;
	b=m+puYs2KoZUd1EyZrWb/dsgXjRQQ9iCZTPSwLIljpNi2PqMA+ejCmflKtX+/k4DqTW
	AMmJ7c5OnauwWHLHD4u+bq1dX3cqzoWfL5h3VSuFFaJHTq/U+ozOMdkm4Q8/+GLcps3H
	ce7t87PYFRGxh78QatnEwJF9BfiMxCMLMnkUQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=KFGZUuESAnG1rkJ/SJYO3ADB/kjkmJ8JjosXxR+Yq3/5/LSM1VivzPa37jVA6JdMa8
	WH8UxXZhut1ufHpYVDTxmO1ZV/31sajAICmPtC3M9XlZ2O5hOnHsEuelhYnaidqGa3CM
	YCxbosA4E+BLjScmGNy7ghjhdpJJAk+dLWy04=
MIME-Version: 1.0
Received: by 10.115.54.2 with SMTP id g2mr1437045wak.160.1249646239266; Fri, 
	07 Aug 2009 04:57:19 -0700 (PDT)
In-Reply-To: <20090807113750.GL6695@thorin>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
	<d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
	<5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
	<20090807113750.GL6695@thorin>
Date: Fri, 7 Aug 2009 17:27:19 +0530
Message-ID: <5277f7fa0908070457p4e417eb4ga09987f10f93f1cf@mail.gmail.com>
From: "J.Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Fri, 07 Aug 2009 11:57:28 -0000

>
> Are you using vga=3D ? =A0I fixed a bug recently (in SVN) that may cause =
this
> behaviour.
>

Then I have to reinstall grub from my sqeeeze box to the usb-stick
again to see the effect.


