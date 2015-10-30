Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZsEct-0001Z1-S7
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2015 14:42:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53126)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <balacobaco@imap.cc>) id 1ZsBmN-0003Dh-Gp
	for grub-devel@gnu.org; Fri, 30 Oct 2015 11:39:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <balacobaco@imap.cc>) id 1ZsBmL-0004Ui-9h
	for grub-devel@gnu.org; Fri, 30 Oct 2015 11:39:47 -0400
Received: from out4-smtp.messagingengine.com ([66.111.4.28]:38822)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <balacobaco@imap.cc>) id 1ZsBmL-0004UR-5c
	for grub-devel@gnu.org; Fri, 30 Oct 2015 11:39:45 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
	by mailout.nyi.internal (Postfix) with ESMTP id 5A88D2089B
	for <grub-devel@gnu.org>; Fri, 30 Oct 2015 11:39:42 -0400 (EDT)
Received: from web2 ([10.202.2.212])
	by compute3.internal (MEProxy); Fri, 30 Oct 2015 11:39:42 -0400
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=imap.cc; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to:x-sasl-enc
	:x-sasl-enc; s=mesmtp; bh=+oeZgqP9aGHmanwVwHeBOK8FCDU=; b=NHRH1/
	JES0k3RWs38rP0RcpJ+BUzMPhyj7qgkAY9T7BQmad9aO7+/ulPO3lEfECqzNebm9
	xxFMEN6rRQA41iDb37ImtqkBxBzr6yr7osrAinlRZ1K3R6P8sKoIMKwI9eFv7qLL
	E+ZBTk9r+prjGy3yMHtlhqdWb2W2l1J47xN14=
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=
	messagingengine.com; h=content-transfer-encoding:content-type
	:date:from:in-reply-to:message-id:mime-version:references
	:subject:to:x-sasl-enc:x-sasl-enc; s=smtpout; bh=+oeZgqP9aGHmanw
	VwHeBOK8FCDU=; b=DD6rphR64+S4tlh25i7zPjQ6X+SEQjs/WY8Q89onJBSOfFO
	HupJrH9m3Eci++oMQ6rvlv+rVaOLuYHvfwSxCHenVO9zbPV9D3A9gs3kS8tz8fKO
	jOQBY98tgQRewBXgFMX0sGk8RKWclA3jie7GnMiKVLtgkK+eOsyFoUuMOtoA=
Received: by web2.nyi.internal (Postfix, from userid 99)
	id 2A0495402D6; Fri, 30 Oct 2015 11:39:42 -0400 (EDT)
Message-Id: <1446219582.3019364.424715177.39046D65@webmail.messagingengine.com>
X-Sasl-Enc: 3T/dkC+KLbBn6cTU4ia2F0R7dCyYR9/zrEWXEYoh5X5g 1446219582
From: Balaco Baco <balacobaco@imap.cc>
To: The development of GRUB 2 <grub-devel@gnu.org>, git@vger.kernel.org,
	savannah-users@gnu.org
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Type: text/plain
X-Mailer: MessagingEngine.com Webmail Interface - html
Subject: Re: [Savannah-users] Anonymous commit (empty Author and Committer)
Date: Fri, 30 Oct 2015 12:39:42 -0300
In-Reply-To: <56338C30.6010302@riseup.net>
References: <56337DF8.5050802@gmail.com> <56338C30.6010302@riseup.net>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 66.111.4.28
X-Mailman-Approved-At: Fri, 30 Oct 2015 14:42:10 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 30 Oct 2015 15:39:48 -0000


> > See 
> > http://git.savannah.gnu.org/cgit/grub.git/commit/?id=206676601eb853fc3
> 19df14cd3398fbdfde665ac
> >
> >
> > 
> > 
> > I was not even aware that this is possible. Is there anything on 
> > server side that can prevent it?
> > 
> > Would be good if commit were amended and force pushed to fix it.
> > 
> > 
> 
> Is this even a problem? I'm pretty sure Git warns you if you try to
> commit something before user.name and user.email are defined, and if
> someone wants to do so, I don't see why you should try to stop them.
> It wouldn't work, anyway; they would just write some simple name like
> "anonymous" and some nonsense email if they really want to be anonymous.
> 

This commit just removed a line from the README:

"Please look at the GRUB Wiki <http://grub.enbug.org> for
testing-procedures."

Is this change something that may justify that it's-not-me-there action?
I agree that it should not be prevented to avoid some pressure
situations that might be (eventually) present. Bogus random data there
would be harder to track. The empty fields are easy, and if it
guarantees some safety to whoever does it, should be the choice.


-- 
http://www.fastmail.com - mmm... Fastmail...


