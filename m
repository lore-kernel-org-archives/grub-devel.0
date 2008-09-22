Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KhdRN-000198-3Z
	for mharc-grub-devel@gnu.org; Mon, 22 Sep 2008 00:54:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KhdRK-00018Q-PY
	for grub-devel@gnu.org; Mon, 22 Sep 2008 00:54:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KhdRJ-00018E-CG
	for grub-devel@gnu.org; Mon, 22 Sep 2008 00:54:26 -0400
Received: from [199.232.76.173] (port=53306 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KhdRJ-00018B-6J
	for grub-devel@gnu.org; Mon, 22 Sep 2008 00:54:25 -0400
Received: from wa-out-1112.google.com ([209.85.146.180]:41360)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KhdRI-0000uF-N0
	for grub-devel@gnu.org; Mon, 22 Sep 2008 00:54:24 -0400
Received: by wa-out-1112.google.com with SMTP id m34so929132wag.10
	for <grub-devel@gnu.org>; Sun, 21 Sep 2008 21:54:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=n+ci3Oy6P+79ONvr6JbOfQpCkzEtapgvQtFSrUgaaII=;
	b=wKOlrUao0lBTFkvgfCRSQy2iW/iOBSGpgZbjp4UmQN7EYaK3vi94DmbJoT+JvByv6h
	eSsCBBI57YvXpajVQi6Js2OUuhAVzcZOSAF8oAoY3bhFWysr58zojZ+qJlEpnDEdSMyv
	J9ag5Pae3nqgXsJn55Lyi0QTAUZKDPfMV/B7U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=NZvMsa4xi1xf7peHqz2Y52xO3geKxvBBt6EyRc999XRNMUZNaNGoxRufv1Uf9VBine
	8sKLduMg+168fKi2d4C2mDNXEqME2G5yKXtVq8NGsV+Er/A9s0YR8oXhAWJe8+nlpLHk
	4yf0Oum7yBagd8KqUmqIPZDBc+Dv6xgV+YA5w=
Received: by 10.114.124.12 with SMTP id w12mr3914602wac.210.1222059263817;
	Sun, 21 Sep 2008 21:54:23 -0700 (PDT)
Received: by 10.115.22.4 with HTTP; Sun, 21 Sep 2008 21:54:23 -0700 (PDT)
Message-ID: <ca0f59980809212154k5f8e9039u40a6bd4b2c7e3971@mail.gmail.com>
Date: Mon, 22 Sep 2008 12:54:23 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <da3a2a260809172041k2f5f4768m3025679832c12b7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <da3a2a260809172041k2f5f4768m3025679832c12b7@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Problem booting os x and testing offer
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
X-List-Received-Date: Mon, 22 Sep 2008 04:54:26 -0000

On Thu, Sep 18, 2008 at 11:41 AM, James Shewey <jdshewey@gmail.com> wrote:
> two things:
>
> 1) I am having trouble booting os x from grub. When I do "chainloader
> /usr/standalone/i386/boot.efi" I get "Error: invalid signature". If I do
> "chainloader -f /usr/standalone/i386/boot.efi" I get a blinking cursor and
> my computer does not do anything else. Any suggestions on resolving this?
>
> 2) I am willing to do any testing that might be helpful on my penryn based
> macbook pro. I have a BS in CS and am employed as a Linux and Mac Solutions
> engineer for the company for which I work. Let me know if there is anything
> I can do that will be helpful. Perhaps I can help to reveal some information
> about blessing boot images.

Hi,

Booting os x can only be used in the efi port of grub2, grub-efi, not
grub-pc. The chainload command of grub-pc is used to load the boot
sector of partition, like MS Windows.


-- 
Bean


