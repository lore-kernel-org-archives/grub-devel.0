Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TBhKf-0005hc-GB
	for mharc-grub-devel@gnu.org; Wed, 12 Sep 2012 03:25:57 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45421)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TBhKX-0005fM-F5
	for grub-devel@gnu.org; Wed, 12 Sep 2012 03:25:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TBhKT-0004Vi-6H
	for grub-devel@gnu.org; Wed, 12 Sep 2012 03:25:49 -0400
Received: from mail-vc0-f169.google.com ([209.85.220.169]:55350)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TBhKT-0004VW-0e
	for grub-devel@gnu.org; Wed, 12 Sep 2012 03:25:45 -0400
Received: by vcbfl13 with SMTP id fl13so2141995vcb.0
	for <grub-devel@gnu.org>; Wed, 12 Sep 2012 00:25:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=8iJIimzliqVULkCpM1s0H2fbP216JHwpAnvmRDftVT0=;
	b=zX14UppMO3X1C+pQak+KJ5fbmH5sSaSD7oTycuILS91isLA8GatFY5FjqIRo8Bh1n7
	yXXWiQ5Q9hvJ3sWuWomWFycc+0zgVtmtjopD4XpcYyxsyOIX43zmSOGk1lufBvVV0tZe
	fXNXnerQV1grANSH/gcqZW5HB237XT7H10a3cA7G9PFeaLbYgp/68SpogTve8l86izKO
	oSdxDPAF4u35GM+vqpqCerf2/hMuQwG5LDWVS2BnqotC3NVxmDDRBGo4qRxEezLBE7ne
	ZCjRxK3YSbar9YRZETvxet/c9ZpeFHeYCaNU5JMJ+AQ/v4CJ7hwCSln0uvlGJffbDnk/
	CG/w==
MIME-Version: 1.0
Received: by 10.58.64.103 with SMTP id n7mr4119031ves.35.1347434744099; Wed,
	12 Sep 2012 00:25:44 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.220.191.66 with HTTP; Wed, 12 Sep 2012 00:25:43 -0700 (PDT)
In-Reply-To: <50475396.8020306@gmail.com>
References: <1341864150-9588-1-git-send-email-jslaby@suse.cz>
	<1341864150-9588-3-git-send-email-jslaby@suse.cz>
	<50475396.8020306@gmail.com>
Date: Wed, 12 Sep 2012 15:25:43 +0800
X-Google-Sender-Auth: sLe10kked4Up_Xadgi7NxD7ABjA
Message-ID: <CAOx4COXwi8exA6gCv5Ryg4eQyWwe41H5zfYqcan8C28aoND3bw@mail.gmail.com>
Subject: Re: [PATCH 3/5] msdos-part: allow embedding in extended partition
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.220.169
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
X-List-Received-Date: Wed, 12 Sep 2012 07:25:55 -0000

2012/9/5 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 09.07.2012 22:02, Jiri Slaby wrote:
>
>> From: Michael Chang <mchang@suse.com>
>>
>> The same as in the previous patch, add a support for installing grub
>> into an extended partition.
>>
>> Here, we do not ignore extended partitions anymore. Instead we call a
>> hook that makes sure we have the partition when installing.
>
>
> This is a kludge and extended partition is just a technical artifact. It
> needs a very good reason to allow installing on those.

Installing on extended partition is one of scenarios for SUSE and
openSUSE installation. If the /boot resides in a logical partition,
the installer would propose installing bootloader to extended
partition.  For historic reasons, we prefer partition bootsector than
mbr, and use a generic mbr boot code to control the booting to active
partition. This is good or bad depends on what's the your view point,
but the point here is that for users who upgrade to grub2, we don't
want to break his current setup and still offer him the same options
he used to install grub. This is the major reason why we have to
install grub2 to extended partition.

I could understand the patch is not good to be accepted , although it
works to solve our problem for now. However we'd like to feedback our
situation here and hope that grub2 could consider to support
installing to extended partition (I believe there must be more people
needs it) or point us a direction how to fix this problem cleanly.

Thanks,
Michael

> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

