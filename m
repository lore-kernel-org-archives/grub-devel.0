Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LjcW5-0006XW-Jl
	for mharc-grub-devel@gnu.org; Tue, 17 Mar 2009 12:51:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LjcW2-0006Ve-JS
	for grub-devel@gnu.org; Tue, 17 Mar 2009 12:51:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LjcVv-0006T4-G1
	for grub-devel@gnu.org; Tue, 17 Mar 2009 12:51:44 -0400
Received: from [199.232.76.173] (port=46061 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LjcVv-0006Sv-8C
	for grub-devel@gnu.org; Tue, 17 Mar 2009 12:51:39 -0400
Received: from mail-fx0-f172.google.com ([209.85.220.172]:64510)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LjcVu-0008Va-Sg
	for grub-devel@gnu.org; Tue, 17 Mar 2009 12:51:39 -0400
Received: by fxm20 with SMTP id 20so131058fxm.42
	for <grub-devel@gnu.org>; Tue, 17 Mar 2009 09:51:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=vXpKOrQKl4KJlL3a/slD18IHsylLb/f+CDOooe/FH9g=;
	b=equDeeoZvPEkY61c5B2NsgmqaqcN6NUx94xamapiduKhhimQoIVAVdAMYGDf6KaTkF
	9aCHlIdNJOIHY3WPNv1j13pa43p66gpkLVmO9yVk7RDkEpTrjBewzzIaQH71ouEjujYZ
	s9UOsp3wQ2r0064gtIZs3MS47DkQhW+UTbWhE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=t2gOcfQReS2yyMAQXmkz+igPWz0P19d+NoiGPRPNdCIIyiCqKqZjBgO1gnjAJl4IME
	ZzMnl+sI7MrK22C4yLJCDUtORzG/IXB7BMFJ8VmiDFYLeTEvw5TOBVHklaOmDi57Q34E
	9ff8J9WDFBsB1XAU8nf8VnG6w799BkbZB7Sxw=
Received: by 10.103.131.18 with SMTP id i18mr100341mun.74.1237308697353;
	Tue, 17 Mar 2009 09:51:37 -0700 (PDT)
Received: from ?129.132.210.140? (vpn-global-dhcp3-140.ethz.ch
	[129.132.210.140])
	by mx.google.com with ESMTPS id 23sm262101mum.37.2009.03.17.09.51.36
	(version=SSLv3 cipher=RC4-MD5); Tue, 17 Mar 2009 09:51:36 -0700 (PDT)
Message-ID: <49BFD518.4040209@gmail.com>
Date: Tue, 17 Mar 2009 17:51:36 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.19 (X11/20090105)
MIME-Version: 1.0
To: Aleaxander@gmail.com, The development of GRUB 2 <grub-devel@gnu.org>
References: <001636457a9ab0f1880465534e32@google.com>
In-Reply-To: <001636457a9ab0f1880465534e32@google.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: When will GSoC 2009 Ideas for GRUB be published?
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
X-List-Received-Date: Tue, 17 Mar 2009 16:51:47 -0000

This page was created by C. Bergström based on my mails and subsequently 
modified by me. Don't consider it to be absolut reference. However BTRFS 
is problematic. AFAIR on-disk format isn't finalized yet. So code 
written now may be broken in the future. It means that probably main 
reference for it is its code. But AFAIR it's under GPLv2. So you can't 
use this code to do the same in grub. Even looking at that code isn't 
advised. So I would say that we shouldn't implement btrfs until its 
on-disk format is finalized and enough documentation on it is published
Aleaxander@gmail.com wrote:
> On Mar 17, 2009 6:55pm, phcoder <phcoder@gmail.com> wrote:
>> http://grub.enbug.org/GSoC/Ideas2009
> 
> 
> Thank you very much. but the BTRFS isn't in that list. Can adding BTRFS 
> file system support for GRUB be an idea? I'm trying it.
> 


-- 

Regards
Vladimir 'phcoder' Serbinenko


