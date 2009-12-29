Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NPe8X-00088r-P1
	for mharc-grub-devel@gnu.org; Tue, 29 Dec 2009 10:37:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NPe8V-00088X-Nx
	for grub-devel@gnu.org; Tue, 29 Dec 2009 10:37:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NPe8R-00087v-2I
	for grub-devel@gnu.org; Tue, 29 Dec 2009 10:37:27 -0500
Received: from [199.232.76.173] (port=47314 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NPe8Q-00087s-Tz
	for grub-devel@gnu.org; Tue, 29 Dec 2009 10:37:22 -0500
Received: from mail-gx0-f215.google.com ([209.85.217.215]:35288)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NPe8Q-0004Hk-HS
	for grub-devel@gnu.org; Tue, 29 Dec 2009 10:37:22 -0500
Received: by gxk7 with SMTP id 7so757048gxk.12
	for <grub-devel@gnu.org>; Tue, 29 Dec 2009 07:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=nLWxETD6htM4iY0P1/QyxnFjmgEjIy3hKxsTv0uqaGo=;
	b=DjmkOwZY5m1/un5We9BMfuBpF8nVndzz5273GTi/oGfq/MRAbyLu99Z6p6hwB+prrW
	HVH6jbOSTGN1n+h5yjMFCc39uu7tBPLfARXbgsNx8y8E+8wDVfin+g6cv4DuCrhX/N+W
	aAvJOhIZrlcbq3ltxH1wHLCcXGRyq9z1gVCPw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=Fb5E6DhMjMjAXNyjWBKsB6eYZvpLkSsgur1Ec/4Ctz/wBrMIuVz2t24kArt+y8doGf
	x7vK/kbpCFn0WOAtKF49rwUKWgkbdFZfLTz1XsNIxMJ1LXGyKMnpezjl8htF++CfTWRp
	JyW+WgCFgfzxPQQEDtYUNFmynSO7YUPCQ4lIo=
Received: by 10.151.92.8 with SMTP id u8mr14365583ybl.101.1262101042043;
	Tue, 29 Dec 2009 07:37:22 -0800 (PST)
Received: from ?192.168.0.75? (cpe-24-174-183-197.satx.res.rr.com
	[24.174.183.197])
	by mx.google.com with ESMTPS id 8sm5122719yxg.42.2009.12.29.07.37.20
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 29 Dec 2009 07:37:20 -0800 (PST)
Message-ID: <4B3A2230.7020200@gmail.com>
Date: Tue, 29 Dec 2009 09:37:20 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B157A71.5060402@gmail.com>
	<4B157B51.2060402@gmail.com>	<4B1582CD.2020906@gmail.com>
	<4B159518.8060709@gmail.com>	<4B15A877.1080604@gmail.com>
	<4B171489.4050009@gmail.com>	<4B17A304.5000204@gmail.com>	<ea1996ba0912282027t6e7aef96q8d4d00ebd58b9417@mail.gmail.com>	<4B398DD5.3070804@gmail.com>
	<ea1996ba0912282127l17bc365di41958c22750d250@mail.gmail.com>
In-Reply-To: <ea1996ba0912282127l17bc365di41958c22750d250@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.info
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
X-List-Received-Date: Tue, 29 Dec 2009 15:37:28 -0000

Bruce O. Benson wrote:

> If I:
> - ...merged the contents of both existing documents into a new one...
> - ...that adhered to the outline you enumerated...
> - ...assigned copyright to FSF...
> - ...rendered in texi, html, and pdf.
> 
> ...Would that be useful for someone to check in to trunk/docs?  I don't
> wanna get deep into a piece of work like that if it's not wanted.

Well I volunteered to do the texi.  That's not my favorite format, but 
it's the Gnu standard.  If I was choosing formats, I'd do it in XML and 
generate text, html, and pdf from the same source.

Currently I've been studying code to try to get the appropriate 
background for the texi, but I do have a preliminary text file started, 
but it really is only an outline right now.  I don't have a schedule 
established. but was thinking I'd have sometihng for review in the next 
month or two.

   -- Bruce


