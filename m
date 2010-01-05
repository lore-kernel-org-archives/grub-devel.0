Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NS2at-0002Nw-P4
	for mharc-grub-devel@gnu.org; Tue, 05 Jan 2010 01:08:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NS2ar-0002LR-EP
	for grub-devel@gnu.org; Tue, 05 Jan 2010 01:08:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NS2am-0002CD-19
	for grub-devel@gnu.org; Tue, 05 Jan 2010 01:08:36 -0500
Received: from [199.232.76.173] (port=44851 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NS2al-0002Bn-Se
	for grub-devel@gnu.org; Tue, 05 Jan 2010 01:08:31 -0500
Received: from mail-yx0-f177.google.com ([209.85.210.177]:46647)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NS2al-00025s-IY
	for grub-devel@gnu.org; Tue, 05 Jan 2010 01:08:31 -0500
Received: by yxe7 with SMTP id 7so15172039yxe.25
	for <grub-devel@gnu.org>; Mon, 04 Jan 2010 22:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type
	:content-transfer-encoding;
	bh=rU32CppAJkeoGE2l4yRTbFQNBNa3UdTUNsk641CXVl8=;
	b=jOq6ZAL9yNMoiqnwB7G67crVDOpz0VL3DDa5/LMj3PScxEm3a9svOOXbV9zc7CdD5p
	JBJH4PmVhpOFduw/ks1/hDNnz2r5Q6YHWfJEtn+aaOOyJFrtd0ZmLJ1EWrvc9I/zyhQR
	7Xvo6b8HD0AjyjGjXR9L5Cy1XytwYxDFU5mRc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=WZ57afmpI4jQbX/3Z9MMh0MMna/oH8KqHmIrEOyO5w2AMAFPEi9yWXDnBmDm4sTK0s
	HKxxhRZa2OTR1Q9cwzM74noFnFGuEZ/bHXV3DzUNYJ3X1UZOHOHWZBQSvTa5YU1g3fSG
	JPMVm4sQl0Bel0x0gfodf+yxxLCWxGbWIaucs=
Received: by 10.150.117.3 with SMTP id p3mr36590446ybc.287.1262671709819;
	Mon, 04 Jan 2010 22:08:29 -0800 (PST)
Received: from ?192.168.0.75? (cpe-24-174-183-197.satx.res.rr.com
	[24.174.183.197])
	by mx.google.com with ESMTPS id 21sm6522067ywh.16.2010.01.04.22.08.28
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 04 Jan 2010 22:08:29 -0800 (PST)
Message-ID: <4B42D75C.9000404@gmail.com>
Date: Tue, 05 Jan 2010 00:08:28 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GRUB Faq
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 05 Jan 2010 06:08:37 -0000

I've been working on grub.texi and I notice a reference to 
http://www.gnu.org/software/grub/grub-faq.html.  I will change that to
grub-2-faq.en.html before I submit it.

I think we should come up with a new list of FAQs here and agree on the 
answers.  I'll be glad to format it.

The current questions are:

Why do you need to rewrite GRUB?
What is the status of GRUB 2?

I would remove both of these and and start with:

I have questions about GRUB2!
What operating systems does GRUB2 support?
What hardware platforms does GRUB2 support?
How does GRUB2 differ from GRUB Legacy (GRUB1)?
How do I create a GRUB2 boot floppy?
How do I create a GRUB2 boot CD-ROM?

How are partitions specified? That seems to be very different from the 
notation in my operating system...

How do I uninstall GRUB2 from my hard disk drive?
I installed GRUB, but it just hangs up. What now?
-----------

What others would you suggest?

By the way, validator.w3.org says grub-2-faq.en.html has 24 errors, but 
that cascades errors.  I only see 5 errors.  I imagine the page is 
formatted by a standard header + body + standard footer, but there is 
one html error in the header too:

...
alt="image of the Head of a GNU" width="129" height"122" />

height is missing an = sign.

   -- Bruce


