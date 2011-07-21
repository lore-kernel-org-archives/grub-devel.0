Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qjlak-0004mA-UA
	for mharc-grub-devel@gnu.org; Thu, 21 Jul 2011 01:14:34 -0400
Received: from eggs.gnu.org ([140.186.70.92]:60008)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yash2learn@gmail.com>) id 1Qjlai-0004i7-1f
	for grub-devel@gnu.org; Thu, 21 Jul 2011 01:14:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yash2learn@gmail.com>) id 1Qjlah-0002qs-6v
	for grub-devel@gnu.org; Thu, 21 Jul 2011 01:14:32 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:46668)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yash2learn@gmail.com>)
	id 1Qjlaf-0002qB-4k; Thu, 21 Jul 2011 01:14:29 -0400
Received: by ewy9 with SMTP id 9so1168744ewy.0
	for <multiple recipients>; Wed, 20 Jul 2011 22:14:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=MgzvN6C5SNxRSga6LrEqzdu7lE5NrNVfsoo1Kzz9hcg=;
	b=u1aPfLAAmzvx7ybpMccAuSpNH4OENlp/QXUNdJzkGADjRdgQMO6rSuwhr8T8HPI4E/
	bRuCj0MrcLJCV50hE36ZzvIPr/GVmXU11xsJ/Flc+lJ0VrUXezHsFocuLzUCQv4nLnui
	RyFkUCly5CdmdLTr8lkERFSw4d9caypcYNvtQ=
MIME-Version: 1.0
Received: by 10.14.37.134 with SMTP id y6mr1382995eea.245.1311225268073; Wed,
	20 Jul 2011 22:14:28 -0700 (PDT)
Received: by 10.14.186.140 with HTTP; Wed, 20 Jul 2011 22:14:28 -0700 (PDT)
In-Reply-To: <CAJnayPBc3yz36=SM2-H+cNPd4-Ra0P5A3R6K1xxK=u_+2bnwvg@mail.gmail.com>
References: <CAJnayPBc3yz36=SM2-H+cNPd4-Ra0P5A3R6K1xxK=u_+2bnwvg@mail.gmail.com>
Date: Thu, 21 Jul 2011 10:44:28 +0530
Message-ID: <CAJnayPAj7=0zYghGYooDJ=D+c3tOhqm6frg+FbzxVs9pCN1b+A@mail.gmail.com>
Subject: Fwd: Legacy GRUB to GRUB2
From: Yash Jain <yash2learn@gmail.com>
To: bug-grub@gnu.org, grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.41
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
X-List-Received-Date: Thu, 21 Jul 2011 05:14:33 -0000

Hello All,
I am using a legacy grub boot-loader with patches provided by GRUB-IMA
for software integrity and =A0also i am using trusted GRUB for few
families.
Now i have to upgrade it to the advanced kernel(2.6.37) which will be
loaded on ext4 DOM,
Could you please let me know how can i upgrade to GRUB2(because
trusted GRUB is based on legacy GRUB) or it is still fine if i can use
the legacy GRUB to load kernel 2.6.37.
and also could you let me know that how can i build the legacy GRUB on
a 64bit machine - when ever i try to build it gives me a error "error:
GRUB requires a working absolute objcopy; upgrade your binutils".

Thanks and Regards,
Yeshpal Jain.

