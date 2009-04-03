Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LppV2-0004kS-4w
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2009 15:56:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LppUz-0004kB-FI
	for grub-devel@gnu.org; Fri, 03 Apr 2009 15:56:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LppUu-0004jE-D4
	for grub-devel@gnu.org; Fri, 03 Apr 2009 15:56:21 -0400
Received: from [199.232.76.173] (port=41765 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LppUu-0004jB-9S
	for grub-devel@gnu.org; Fri, 03 Apr 2009 15:56:16 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:37702)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LppUt-0007IR-Pl
	for grub-devel@gnu.org; Fri, 03 Apr 2009 15:56:16 -0400
Received: by ti-out-0910.google.com with SMTP id y8so1045613tia.10
	for <grub-devel@gnu.org>; Fri, 03 Apr 2009 12:56:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=W0Kl95wjeYjI2eL1S03NqIuj04yeJ9ByTTDijWvuw0o=;
	b=hr92MCHJ52qgqnbyds0S+z2DogWq+6j3H5T1fp2kw0noQvz+CCVQFqqoXx2KbQs2Og
	1SiaRLVDpwoqnmpyr/OOmZY8IKEW5ZkIdxeJaNkBvEb7mVLEGAaQqaTNmRYIO69KK3/g
	dG4D/3CdzO5Re/ea8Xkg/FeIExwF+CHGDUnfQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ohvem9+2EjZRv4QxWZCw+P1PEBXY3dkvET2/Jqxmoo2ohMxO/VdK6VTxDyab38kngt
	T1Owt/vUcMtPDLyydMm9Fptg2SNKDIU+AtHT8hp8YVcMSoJinQVjzvWDPqSBfq9AhYK/
	/7MV7d3MXKe/lbSJNLt+Sr9041IsFfoGRT5gQ=
MIME-Version: 1.0
Received: by 10.110.68.10 with SMTP id q10mr2193042tia.48.1238788574040; Fri, 
	03 Apr 2009 12:56:14 -0700 (PDT)
In-Reply-To: <200904040443.50628.okuji@enbug.org>
References: <200904040443.50628.okuji@enbug.org>
Date: Sat, 4 Apr 2009 03:56:14 +0800
Message-ID: <ca0f59980904031256q5cb15912t5cf7ad49826a68f8@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: r2010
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
X-List-Received-Date: Fri, 03 Apr 2009 19:56:22 -0000

On Sat, Apr 4, 2009 at 3:43 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> At r2010, Bean added fake_bios_data, and this function calls grub_printf. Why
> not grub_dprintf? Was there any reason to print a message on the screen?

Hi,

Well, I'm actually planning to move fake_bios_data to a separate
module loadbios, so that linux loader would be cleaner. The message is
for debug purpose, it could be replaced with grub_dprintf.

-- 
Bean


