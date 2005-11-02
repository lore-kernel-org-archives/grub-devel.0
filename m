Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXFYw-0005jc-LG
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2005 05:09:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXFYF-0005Aa-PI
	for grub-devel@gnu.org; Wed, 02 Nov 2005 05:09:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXFTe-0003K8-Q4
	for grub-devel@gnu.org; Wed, 02 Nov 2005 05:04:19 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXFIg-0001Xf-PF
	for grub-devel@gnu.org; Wed, 02 Nov 2005 04:52:59 -0500
Received: from [193.144.10.29] (helo=relay1.udl.es)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EXFIg-0001oU-P0
	for grub-devel@gnu.org; Wed, 02 Nov 2005 04:52:59 -0500
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay1.udl.es (8.13.4/8.13.4) with ESMTP id jA29q2mn004391
	for <grub-devel@gnu.org>; Wed, 2 Nov 2005 10:52:12 +0100
Received: from epssu-25 (eupsu_25 [172.16.3.205])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id jA29bRe29478
	for <grub-devel@gnu.org>; Wed, 2 Nov 2005 10:37:32 +0100 (MET)
Date: Wed, 02 Nov 2005 10:37:32 +0100
From: "adrian15" <adrian15@raulete.net>
To: grub-devel@gnu.org
In-Reply-To: <200511010611.jA16B6Bq030884@dell01.dinaserver.com>
References: <200511010611.jA16B6Bq030884@dell01.dinaserver.com>
Message-ID: <jbm.20051102103732.8155fddb@epssu-25>
X-Mailer: JBMail 3.2
X-Virus-Scanned: ClamAV 0.86.1/1156/Tue Nov  1 23:40:51 2005 on relay1.udl.es
X-Virus-Status: Clean
Subject: Re: Scripting support (PATCH)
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
X-List-Received-Date: Wed, 02 Nov 2005 10:09:43 -0000

> > I think also. Because theese modifications are lost after boot they >
> are generally modified only to boot one time an OS with specifical >
> parameters and you don't need scripts for this.
> 
> Right.  The only reason I see for editing the script in general is to
> edit some menu generation routine.  But that is a very rare case I
> think.  If it turns out not to be a rare case, we can provide this
> feature later on.

I'm not quite sure if this discussion will affect my next development of 
GSD based on grub2 but I'll tell you my opinnion:

Grub2 config files should be interpreted as if you were running a bash 
script. (I actually don't know if it corresponds to approach #1 or #2 or if 
it hasn't any relation with it)

The thing is that for developing GSD easily I will need some menu 
generation routines... althought... now that I think it better...
I can made these routines from normal bash scripts.

In conclusion, I'm quite confused but try to help further GSD development.

adrian15

Grub Super Disk (GSD) : http://adrian15.raulete.net/grub/



