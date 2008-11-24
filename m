Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L4iPu-0005Gt-1o
	for mharc-grub-devel@gnu.org; Mon, 24 Nov 2008 15:52:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L4iPs-0005FJ-QK
	for grub-devel@gnu.org; Mon, 24 Nov 2008 15:52:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L4iPq-0005Cb-Jg
	for grub-devel@gnu.org; Mon, 24 Nov 2008 15:52:19 -0500
Received: from [199.232.76.173] (port=49249 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L4iPq-0005CU-GK
	for grub-devel@gnu.org; Mon, 24 Nov 2008 15:52:18 -0500
Received: from ey-out-1920.google.com ([74.125.78.149]:1374)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1L4iPo-0007HO-Lv
	for grub-devel@gnu.org; Mon, 24 Nov 2008 15:52:17 -0500
Received: by ey-out-1920.google.com with SMTP id 4so1055452eyg.24
	for <grub-devel@gnu.org>; Mon, 24 Nov 2008 12:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=KT032WQY/se5mf0RMi+2KGXzKijTt8b67t1ldt0KNqo=;
	b=w7CQsfP84E1EKpjaXP+5mXAiP36pGKpvakE4nP2m9A3LOPhHS+DKtxJR7XQ4fz0VWx
	xeK43E52bz3UNbtrXtgsssSkCj8uRc26iGuNSiDY35zRFUfxOFnmajkKzPXcQPUggpRt
	dP9YRtZQ4OgnCcScueWLKJyNFEuOPqfcqyDII=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=dvqEZN7HIx045augjV1lEUHqSGKVzs24564HrU2kWUPHWXiobW+LtRt3r38ShF5pef
	n+HQKH24j0UHDb294xQBqRAQ13+71DmTFioavpcIIqr+Gld0eLnh6WepfVUM5UjDd42W
	PlS1gN1e1g8qDMILCCC4N7Q/gjB2U10Uxbv80=
Received: by 10.86.72.15 with SMTP id u15mr2458831fga.45.1227559933961;
	Mon, 24 Nov 2008 12:52:13 -0800 (PST)
Received: by 10.86.79.20 with HTTP; Mon, 24 Nov 2008 12:52:13 -0800 (PST)
Message-ID: <511f47f50811241252k4ac181f1la164f7019620e520@mail.gmail.com>
Date: Tue, 25 Nov 2008 02:22:13 +0530
From: shirish <shirishag75@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <da3a2a260811231243td76ebb4u6b51967d91b5d47f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <511f47f50811190123m70b70b96l7bfb74f0fd20bcd1@mail.gmail.com>
	<511f47f50811200510w3596865ei4188225038f28b8a@mail.gmail.com>
	<1227198042.10629.6.camel@dv> <200811221851.38569.okuji@enbug.org>
	<da3a2a260811231243td76ebb4u6b51967d91b5d47f@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [OT] made a blog post about grub 1.96+20080724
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
X-List-Received-Date: Mon, 24 Nov 2008 20:52:21 -0000

Hi all,
 While I don't think I have the skills to make good documentation but
that's not just the issue of that post. What is also felt is the
necessity of making a good GUI-based tool (say for changing timeouts
or for changing the wallpaper and stuff like that). There may be a
case for having a tool which could do atleast some of the things which
today needs to be dirtied by hand (configuring the parameters in
/etc/default/grub or elsewhere)

What I would probably be able to help is test (if somebody makes such
a tool or does some documentation)

My whole idea of making the blog post was simply this :-

While its appreciable the efforts being undertaken and the work being
done its not easy for general/generic users who may not want to use a
text-editor to edit a file or two and may perhaps prefer a GUI to do
specific tasks.

Apart from understanding the syntax, one has to also remember which
setting needs to go where . Either/or in /etc/default grub or any of
the /etc/grub.d/ folders which indirectly/directly affect behavior of
GRUB.

I hope simply that people find something worthy in all this.
-- 
          Regards,
          Shirish Agarwal
  This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/
http://flossexperiences.wordpress.com
065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17


