Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OHvub-0008Aq-Uj
	for mharc-grub-devel@gnu.org; Fri, 28 May 2010 05:31:29 -0400
Received: from [140.186.70.92] (port=36836 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OHvuW-00089s-Hl
	for grub-devel@gnu.org; Fri, 28 May 2010 05:31:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OHvuV-0001RI-HL
	for grub-devel@gnu.org; Fri, 28 May 2010 05:31:24 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:42130)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OHvuV-0001RA-DM
	for grub-devel@gnu.org; Fri, 28 May 2010 05:31:23 -0400
Received: by vws13 with SMTP id 13so893299vws.0
	for <grub-devel@gnu.org>; Fri, 28 May 2010 02:31:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=F0D2xfYn6ShkBITxx2kYViMtDBgqzupf/27RvdB62I0=;
	b=boaiMvmMqrsDaCmvbBvlinQgOBPwMgkVgteGPdaa5DPAsFzY+3IKeZkQn4IcA14BkN
	Ns8OaqCF6JCRyh6pe+903ftppTIAoRTeAlnXG4yKOIPMq6jtn9PpYbGwi2SraA/FE7FO
	sz2aQqNlmpU5X/e/pbtV9GsdCGDP9C2iS7U1Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=bEsCfNgHC5sy//zjUfbo60JYeecR/V/YHccqwGGDfBDtmDiMN/gkj2rIGUeagaymom
	hp9SPbuLiXCFfC3T1VJvu1xONZ+ULz7JsPEkBRC2IqDPqIp9mxrQ0ZOGjHfEyXyDzKls
	MQCaSqEx8h3kDmhwvr6rcOT2sWNix7lzyVGRI=
MIME-Version: 1.0
Received: by 10.220.121.152 with SMTP id h24mr8559043vcr.81.1275039081050; 
	Fri, 28 May 2010 02:31:21 -0700 (PDT)
Received: by 10.220.108.129 with HTTP; Fri, 28 May 2010 02:31:20 -0700 (PDT)
In-Reply-To: <4BFA94A8.6030407@gmail.com>
References: <4BFA94A8.6030407@gmail.com>
Date: Fri, 28 May 2010 15:01:20 +0530
Message-ID: <AANLkTikHclOoBn_LTwLUHo4ajwxbGsljq03nmvjxGeQb@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Patch] File name transformations & grub-mkconfig 
	--root-directory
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
X-List-Received-Date: Fri, 28 May 2010 09:31:26 -0000

A general comment, not specific your patch:  IMO we should make these
scripts in grub.d, standalone, i.e., instead of assuming some
environment variables (like GRUB_DEVICE), they should accept values
through command line arguments, like --root-device=/dev/sda or
similar.

Thus, final result should be something like, with appropriate cmdline
parameters, 10_linux script should print menu entries for all
identified Linux distros, etc.




-- 
bvk.chaitanya

