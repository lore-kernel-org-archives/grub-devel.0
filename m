Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NKPNd-0005kG-T6
	for mharc-grub-devel@gnu.org; Mon, 14 Dec 2009 23:51:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NKPNc-0005jy-0R
	for grub-devel@gnu.org; Mon, 14 Dec 2009 23:51:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NKPNW-0005jO-JU
	for grub-devel@gnu.org; Mon, 14 Dec 2009 23:51:22 -0500
Received: from [199.232.76.173] (port=45689 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NKPNW-0005jL-EQ
	for grub-devel@gnu.org; Mon, 14 Dec 2009 23:51:18 -0500
Received: from mail-vw0-f176.google.com ([209.85.212.176]:57757)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NKPNW-0007jI-4K
	for grub-devel@gnu.org; Mon, 14 Dec 2009 23:51:18 -0500
Received: by vws6 with SMTP id 6so1066580vws.14
	for <grub-devel@gnu.org>; Mon, 14 Dec 2009 20:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=WCXXjwiNFW/4wpjTncxMnGQ5+4cnGtSZMfKDOwl2mRc=;
	b=DPt+P0VFrRjDphFx7QA0GUjysSvZHo9YFJ21iWIwMGO3sA5HJtPK2OOhmQqe7wsEk9
	2nEVRGVc6fofJndjAcEX97Yz8m3x7SNcNVRdQ8VAeASwIeUWNjVL+rK3OIwVMTP1k7Nl
	DBeW/bXOP53AOaK2vDzSonDn2p8V3nUUGMpHg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=fvsxo4ApVmP5ScDj/x7bX//fVBN91zkoVfLmS8v6X3Me501biWYyPD/Skjk7uPoIl3
	0SS6vHTe2NwdZXvmJLWiWUjkGq4WHNpwQ9cYJQrBIPnRSXT/5vOtKFGkDk68qloc/Bhh
	hTmRktA8WYyi5zECj0tfHCaNdOLQ18Tl/EOUw=
MIME-Version: 1.0
Received: by 10.220.127.26 with SMTP id e26mr1104643vcs.39.1260852676770; Mon, 
	14 Dec 2009 20:51:16 -0800 (PST)
In-Reply-To: <20091214234808.GC29506@pina.cat>
References: <20091214234808.GC29506@pina.cat>
Date: Tue, 15 Dec 2009 10:21:16 +0530
Message-ID: <d019d53c0912142051g9f86e19x674a14037b1100b@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Unittests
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
X-List-Received-Date: Tue, 15 Dec 2009 04:51:24 -0000

Hi Carles,


Yes, I wrote unit testing framework and is available as a patch here:
http://lists.gnu.org/archive/html/grub-devel/2009-11/msg00349.html  It
is not reviewed and is very basic as of now.  It has no example for
scripted tests, but can be added using check_SCRIPTS make/rmk
variable, similar to check_PROGRAMS.

Currently I am working on rewriting grub script lexer using flex,
which also needs serious unit tests to ensure that nothing breaks.  So
we will see some action in this front soon :-)

BTW, I am yet to send my copyright papers (i will send in couple of
days), so my patches are not committed.


-- 
bvk.chaitanya


