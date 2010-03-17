Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ns2xT-0002am-P1
	for mharc-grub-devel@gnu.org; Wed, 17 Mar 2010 19:47:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ns2xR-0002Y6-N1
	for grub-devel@gnu.org; Wed, 17 Mar 2010 19:47:25 -0400
Received: from [140.186.70.92] (port=49585 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ns2xQ-0002WQ-7i
	for grub-devel@gnu.org; Wed, 17 Mar 2010 19:47:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <carlespina@gmail.com>) id 1Ns2xP-0007Ft-6Z
	for grub-devel@gnu.org; Wed, 17 Mar 2010 19:47:24 -0400
Received: from mail-bw0-f221.google.com ([209.85.218.221]:56048)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <carlespina@gmail.com>) id 1Ns2xO-0007Fm-TF
	for grub-devel@gnu.org; Wed, 17 Mar 2010 19:47:23 -0400
Received: by bwz21 with SMTP id 21so1706663bwz.15
	for <grub-devel@gnu.org>; Wed, 17 Mar 2010 16:47:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:sender:received:received
	:received:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=R6XQwLNbvSmbNaTAP6qndUHBkCCtSPRs+EP9/MWnX+w=;
	b=KUiL+iMbLTSa3ufOQiVqZ/SHbEZwkGl4rh8GcHDDWjbCKWcnZR7Dle4rZIb2FQjord
	W6RCIQp4AglORVw3TSxBYzmucbSl450dPXTGZ1zrPKEoMepf0TnpSNEO8udt2sbR2Z8V
	S9b5a3zuHxzbn0Fm0vmWe42jeuBzRbQkBU7ck=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	b=G9dWre3m5kkYThYgTvZdb12Y/48Jvr520bvn8eu8G2l3zN4OoKjyXVVckaZyaKZc6D
	0qHxBlCCeLxM/qLBDsfMfF0+OBeEyKABlMBfZqnChz/VK5OAincnb4PXbYZl2Vn1UW9/
	IzTmp/EXcpvbE5J8tFlbGf8K1sixqaPpYZV90=
Received: by 10.204.2.196 with SMTP id 4mr482928bkk.121.1268869641238;
	Wed, 17 Mar 2010 16:47:21 -0700 (PDT)
Received: from mail.pina.cat (197.Red-80-32-81.staticIP.rima-tde.net
	[80.32.81.197])
	by mx.google.com with ESMTPS id a11sm32840694bkc.21.2010.03.17.16.47.20
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 17 Mar 2010 16:47:20 -0700 (PDT)
Sender: Carles Pina i Estany <carlespina@gmail.com>
Received: from pinux (cpc2-hari6-0-0-cust86.hari.cable.virginmedia.com
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id C292E288F2FEE
	for <grub-devel@gnu.org>; Thu, 18 Mar 2010 00:47:18 +0100 (CET)
Received: from pinux (localhost.localdomain [127.0.0.1])
	by pinux (Postfix) with ESMTP id 2EC56894F9E
	for <grub-devel@gnu.org>; Wed, 17 Mar 2010 23:47:18 +0000 (GMT)
Received: by pinux (Postfix, from userid 1000)
	id 7E554894F9B; Wed, 17 Mar 2010 23:12:11 +0000 (GMT)
Date: Wed, 17 Mar 2010 23:12:11 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100317231211.GA30386@pina.cat>
References: <4BA0FFCC.3000109@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4BA0FFCC.3000109@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Broken build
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
X-List-Received-Date: Wed, 17 Mar 2010 23:47:25 -0000


Hi,

On Mar/17/2010, Bruce Dubbs wrote:
> With the addition of the internationalization code, building GRUB in
> a separate directory fails.

I'll take a look into it "soon" (next days or next week)

Probably it's an easy thing, if someone checks it before please report
:-)

Thanks for the report,

-- 
Carles Pina i Estany
	http://pinux.info


