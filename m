Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVMC4-0000pu-Rf
	for mharc-grub-devel@gnu.org; Tue, 10 May 2005 00:18:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVMBu-0000kn-7k
	for grub-devel@gnu.org; Tue, 10 May 2005 00:17:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVMBp-0000iH-60
	for grub-devel@gnu.org; Tue, 10 May 2005 00:17:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVMBn-0000Xv-PG
	for grub-devel@gnu.org; Tue, 10 May 2005 00:17:48 -0400
Received: from [64.233.184.198] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVM9I-00010x-Cb
	for grub-devel@gnu.org; Tue, 10 May 2005 00:15:12 -0400
Received: by wproxy.gmail.com with SMTP id 36so2162225wra
	for <grub-devel@gnu.org>; Mon, 09 May 2005 21:08:54 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:reply-to:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=EH0aPWbgedC9dowP7CRmOFAa8XoRZXTWznb8rNmn2/kGfrR8gi49SN+DlosKLVuB5nGhrwUHSB/PKVu6eWK8tvtVMbIi0lK3wuPWJum1+Rc9nYjWfga18DAkjJZ6eJNZM9fPDUgcgruX/xGYZrLLBYBtMgIS53Ato3Uv5kjzbZE=
Received: by 10.54.8.35 with SMTP id 35mr243090wrh;
	Mon, 09 May 2005 21:08:54 -0700 (PDT)
Received: by 10.54.34.79 with HTTP; Mon, 9 May 2005 21:08:54 -0700 (PDT)
Message-ID: <29f91651050509210875fd61ed@mail.gmail.com>
Date: Tue, 10 May 2005 00:08:54 -0400
From: alfred hitch <alfred.hitch@gmail.com>
To: grub-devel@gnu.org
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Subject: memory probing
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
X-List-Received-Date: Tue, 10 May 2005 04:17:58 -0000

Hi All,

I am trying to understand working of bootloaders and have a question
(which might be very elementary perhaps).

I wanted to understand how does bootloaders probe memory installed on
system and thus pass the correct mem option across to linux kernel
say.

Can someone please explain if this is dependant on bios necessarilly,
as I am looking for doing something similar on ixdp425 plattform.

Can u please point me to some relavant doc / code ..=20

Cheers,
Alfred


