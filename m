Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1BI4jz-0007VC-JA
	for mharc-grub-devel@gnu.org; Mon, 26 Apr 2004 07:57:39 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1BI4Xa-0005ia-Nl
	for grub-devel@gnu.org; Mon, 26 Apr 2004 07:44:50 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1BI4Tf-0004Un-FD
	for grub-devel@gnu.org; Mon, 26 Apr 2004 07:41:18 -0400
Received: from [213.228.0.176] (helo=postfix4-2.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1BI4Rk-0003mp-W5
	for grub-devel@gnu.org; Mon, 26 Apr 2004 07:38:49 -0400
Received: from openbrick.enbug.org (boitelle-1-82-66-127-114.fbx.proxad.net
	[82.66.127.114])
	by postfix4-2.free.fr (Postfix) with ESMTP id C9AFC940C4
	for <grub-devel@gnu.org>; Mon, 26 Apr 2004 13:38:45 +0200 (CEST)
Received: from localhost (localhost [127.0.0.1])
	by openbrick.enbug.org (Postfix) with ESMTP id 39D77177500
	for <grub-devel@gnu.org>; Mon, 26 Apr 2004 15:39:51 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 26 Apr 2004 13:42:06 +0200
User-Agent: KMail/1.5.3
References: <20040423034250.GA9407@cefala.org>
	<200404231342.10697.okuji@enbug.org>
	<20040423130130.GB18733@openbios.org>
In-Reply-To: <20040423130130.GB18733@openbios.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200404261342.06229.okuji@enbug.org>
Subject: Re: creating a new driver
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 26 Apr 2004 11:57:23 -0000

On Friday 23 April 2004 15:01, Stefan Reinauer wrote:
> Has there been any discussion with the development folks of other
> bootloaders? It'd sure enough make sense to coordinate such things
> with etherboot and/or filo to prevent duplicate work being done.

We have already done. Ken Yap, the author of Etherboot, does not have 
any interest in disk-based boot loaders. So there is no point where we 
can collaborate. We send patches to Ken Yap, but we cannot expect that 
he does anything for GRUB.

FILO? It uses GRUB code, but I have never been touched by the author.

> I've started cleaning them up to be both 64bit and big-endian clean,
> but there's some places left that need further fixing. If grub2 aims
> at being more than an x86-only project, it would make sense to
> include these fixes in grub2 as well. Also the grub filesystem driver
> interface could use some cleanup to make it even simpler. Really
> rewriting things from scratch would be overkill though..

Haven't you read this page:
http://www.nongnu.org/pupa/

As Joroen pointed out, we have been writing it from scratch.

Okuji



