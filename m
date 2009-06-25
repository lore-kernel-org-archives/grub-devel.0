Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJt3h-000810-TE
	for mharc-grub-devel@gnu.org; Thu, 25 Jun 2009 13:48:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJt3g-00080a-LP
	for grub-devel@gnu.org; Thu, 25 Jun 2009 13:48:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJt3c-0007vt-0F
	for grub-devel@gnu.org; Thu, 25 Jun 2009 13:48:24 -0400
Received: from [199.232.76.173] (port=35417 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJt3b-0007vd-Pu
	for grub-devel@gnu.org; Thu, 25 Jun 2009 13:48:19 -0400
Received: from c60.cesmail.net ([216.154.195.49]:32967)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MJt3b-0006XE-6U
	for grub-devel@gnu.org; Thu, 25 Jun 2009 13:48:19 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 25 Jun 2009 13:48:17 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 068AD34C6A
	for <grub-devel@gnu.org>; Thu, 25 Jun 2009 13:54:51 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980906250854s1b573c96nb686dc0598d0c110@mail.gmail.com>
References: <ca0f59980906242107w87a858se27f5964547a70fd@mail.gmail.com>
	<20090625123659.GA6874@thorin> <200906250650.56025.colin@gibibit.com>
	<20090625142555.GB2457@thorin>
	<ca0f59980906250854s1b573c96nb686dc0598d0c110@mail.gmail.com>
Content-Type: text/plain
Date: Thu, 25 Jun 2009 13:48:15 -0400
Message-Id: <1245952095.18261.3.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] New menu design based on MVC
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
X-List-Received-Date: Thu, 25 Jun 2009 17:48:24 -0000

On Thu, 2009-06-25 at 23:54 +0800, Bean wrote:

> Once the official version is out, people could start creating theme
> files, which make it more difficult to change the format. I think it'd
> be better if we can make it right the first time.

I tend to agree with Robert here.  It's more important to make a stable
release.  As for the themes, we should make it clear that there will be
incompatible changes in the menu and the graphics subsystem, so that
theme authors are prepared to deal with it.

We should not be constrained by the expectations that we explicitly
disclaim.

-- 
Regards,
Pavel Roskin


