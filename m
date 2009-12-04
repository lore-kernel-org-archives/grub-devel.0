Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGSNv-0006WG-Ia
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 02:15:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGSNr-0006Q4-NV
	for grub-devel@gnu.org; Fri, 04 Dec 2009 02:15:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGSNo-0006JT-4u
	for grub-devel@gnu.org; Fri, 04 Dec 2009 02:15:19 -0500
Received: from [199.232.76.173] (port=52068 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGSNn-0006J5-M8
	for grub-devel@gnu.org; Fri, 04 Dec 2009 02:15:15 -0500
Received: from mail-vw0-f183.google.com ([209.85.212.183]:45612)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NGSNn-0008Gz-IZ
	for grub-devel@gnu.org; Fri, 04 Dec 2009 02:15:15 -0500
Received: by vws13 with SMTP id 13so1042737vws.25
	for <grub-devel@gnu.org>; Thu, 03 Dec 2009 23:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=4POm0JMqtWAOeT+sd8oH74Fj5WyNOiDtcg4RulpeHWs=;
	b=cPE1fXA4KMK0iOaoh++U+hnGg7ladhXiUbqGiEwOUgp1R/Zc/aLpUnYeWNvWOvr8M7
	4E8b5pJ5pdKOyDxgFYnnq6tFe6FenjAcveAsYZyRgStuEKnlBjB4svJZ7VYC6JaBEB85
	UaZKH3/u6f7mJZ9YFnlWGpqhRnbxgzRojxBKM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=osenNt8iOYDdHe+22PTQEJy0VNJsRA6vPwXs2Mi/QbeQmlDweERnTuxL58o4Zj4Q1W
	f8iaunfafACtS0tL9gMs8IyZG3YyJEq74bESRs69ww/9zIFqiaRCG9unNpzuSfAgeiOK
	qRqsa96AB1NJeBYrUVn4inap9/ck0SOkEcRYE=
MIME-Version: 1.0
Received: by 10.220.126.224 with SMTP id d32mr3450739vcs.57.1259910915119; 
	Thu, 03 Dec 2009 23:15:15 -0800 (PST)
In-Reply-To: <d019d53c0912021938j727e44d4h5e60afc2a6a636e6@mail.gmail.com>
References: <d019d53c0911130945n7187640dj8a22e03f47494564@mail.gmail.com>
	<1259166879.2806.9.camel@fz.local>
	<d019d53c0912021938j727e44d4h5e60afc2a6a636e6@mail.gmail.com>
Date: Fri, 4 Dec 2009 07:15:15 +0000
Message-ID: <d019d53c0912032315h78bbfd7et73994c72ed4ba43f@mail.gmail.com>
From: BVK <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC][PATCH] Basic unit testing support for GRUB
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
X-List-Received-Date: Fri, 04 Dec 2009 07:15:20 -0000

Please see the other thread "Syntax checker for GRUB script
configuration file" for this tool.



-- 
bvk.chaitanya


