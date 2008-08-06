Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQpXy-0002Ro-AY
	for mharc-grub-devel@gnu.org; Wed, 06 Aug 2008 16:23:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQpXw-0002Nx-Jc
	for grub-devel@gnu.org; Wed, 06 Aug 2008 16:23:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQpXv-0002Lz-TU
	for grub-devel@gnu.org; Wed, 06 Aug 2008 16:23:47 -0400
Received: from [199.232.76.173] (port=54089 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQpXv-0002Lb-Io
	for grub-devel@gnu.org; Wed, 06 Aug 2008 16:23:47 -0400
Received: from mammon.gorven.za.net ([78.46.253.195]:48718
	helo=mail.gorven.za.net) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1KQpXv-00053t-8z
	for grub-devel@gnu.org; Wed, 06 Aug 2008 16:23:47 -0400
Received: from mail.gorven.za.net (localhost [127.0.0.1])
	by mail.gorven.za.net (Postfix) with ESMTP id F0831A78D
	for <grub-devel@gnu.org>; Wed,  6 Aug 2008 22:23:44 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=9YKAQrcr8zDfT
	YFd4dZ/3jvNzq8=; b=AASwZ2mTkBs2MwF/6wOt6LpVvNQT8CaxxLoWqqZXsy7wT
	+LIDv8zx44qyVhJ9er+7j+mj9XZxglGGsjqyFbwtoFIoq8kXal+gNoq791jV4CNZ
	o9+mNDKz6X3hVynCyC0y1tjra6My5PlInPryOexs/ac7lQbav0Bzsti2DPqwnQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to:subject
	:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=i0NHj8K
	Df9SFIw6fWWGIAl/AvAjDYjZIetPv02tClvusOVK3Ph/Too8mBN6ymEPSD8qu7rB
	PB3iZLgVDtRWt4H7zBld3eUGgXjUyTvrRlAnAUZO36axfqb575fGce/l0267OKCo
	CxxCdnq7r+O0T1B54+6GNVkzG0gcK1FBG1lU=
Received: from molech (dsl-241-102-83.telkomadsl.co.za [41.241.102.83])
	by mail.gorven.za.net (Postfix) with ESMTPSA id 7120CA0A6
	for <grub-devel@gnu.org>; Wed,  6 Aug 2008 22:23:44 +0200 (CEST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 6 Aug 2008 22:23:40 +0200
User-Agent: KMail/1.9.9
References: <e34e015f6dd4b2d4798cef96b3b96755.squirrel@mail.voxel.net>
	<20080806200129.GB30755@thorin>
In-Reply-To: <20080806200129.GB30755@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200808062223.41001.michael@gorven.za.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 1)
Subject: Re: Encryption Support for GRUB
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
X-List-Received-Date: Wed, 06 Aug 2008 20:23:49 -0000

On Wednesday 06 August 2008 22:01:29 Robert Millan wrote:
> I think the first you should do is check the list archives.  IIRC there was
> someone else already working on this (not sure if he's still active,
> though).

I'm basically waiting for my patch to be reviewed, and for a response 
regarding the code I've incorporated from other projects.

Michael

-- 
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID D33AEB31


