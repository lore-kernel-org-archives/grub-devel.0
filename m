Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CI8uG-0005WC-PL
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2004 12:56:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CI8uF-0005Vr-8I
	for grub-devel@gnu.org; Thu, 14 Oct 2004 12:56:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CI8uE-0005VT-Gh
	for grub-devel@gnu.org; Thu, 14 Oct 2004 12:56:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CI8uE-0005VH-96
	for grub-devel@gnu.org; Thu, 14 Oct 2004 12:56:46 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CI8ms-0003Rv-IK
	for grub-devel@gnu.org; Thu, 14 Oct 2004 12:49:10 -0400
Received: from localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 1691AF5E9B0B
	for <grub-devel@gnu.org>; Thu, 14 Oct 2004 18:49:10 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 14 Oct 2004 18:49:41 +0200
User-Agent: KMail/1.6.1
References: <D718362E-1C05-11D9-AD2F-000A95A0560C@penguinppc.org>
	<17BF93EC-1DF0-11D9-84B9-000A95A0560C@penguinppc.org>
In-Reply-To: <17BF93EC-1DF0-11D9-84B9-000A95A0560C@penguinppc.org>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200410141849.41635.okuji@enbug.org>
Subject: Re: [ppc] ASFLAGS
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
X-List-Received-Date: Thu, 14 Oct 2004 16:56:47 -0000

On Thursday 14 October 2004 16:48, Hollis Blanchard wrote:
> Okujisan, do you know why genmk.rb isn't using ASFLAGS?

Yes, it is a bug. Please fix it.

BTW, why does the ppc port use sbin_UTILITIES for grubof? This must be a 
wrong use. It should use pkgdata_IMAGES or something.

Okuji


