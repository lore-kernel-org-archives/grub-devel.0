Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JBkXZ-0000Mh-QT
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2008 00:28:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JBkXX-0000ML-90
	for grub-devel@gnu.org; Mon, 07 Jan 2008 00:28:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JBkXV-0000Ls-Ad
	for grub-devel@gnu.org; Mon, 07 Jan 2008 00:28:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JBkXV-0000Lp-2n
	for grub-devel@gnu.org; Mon, 07 Jan 2008 00:28:45 -0500
Received: from wa-out-1112.google.com ([209.85.146.177])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1JBkXU-0001C2-Up
	for grub-devel@gnu.org; Mon, 07 Jan 2008 00:28:45 -0500
Received: by wa-out-1112.google.com with SMTP id k34so12336838wah.10
	for <grub-devel@gnu.org>; Sun, 06 Jan 2008 21:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Ipkxrp71uuodKulWoI3oJg7+9+WXAuzca9CWcZvPqoQ=;
	b=sMYQyWLC3yszFeRDgW8X8zLWwuXDCVEV+Fu3AZ6/kyaKu9OTj7n30q0XFkIsch+wCT2maADncNYurLLZU9g67QNRFKeiKIo/RnFMSj36R8cIcd9kDZ+LbquJn9DzMY1ZcP/Smj9Cl1GX+eXu8OosK7V68euQCv64qUc7AE2oQas=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=MbHwCCs4eFoR71kyyVM6FhYE2v5/41NfFJG3z4IxMtD01QI76wueEnNGy6EyHatqAy6/AoEc6HDwW9j0aPUS9gOZg07vc2mWKnvsKS0AlYoOegAgbSeTfn6VzwoNKtrcvKQNK3ti74g/SUI+qqRnD+J7/sCGtdKputbI7iOl8yg=
Received: by 10.115.77.1 with SMTP id e1mr5255764wal.103.1199683722759;
	Sun, 06 Jan 2008 21:28:42 -0800 (PST)
Received: by 10.114.196.4 with HTTP; Sun, 6 Jan 2008 21:28:42 -0800 (PST)
Message-ID: <b6a2187b0801062128y1e66de37q40a4a7de47b5682d@mail.gmail.com>
Date: Mon, 7 Jan 2008 13:28:42 +0800
From: "Jeff Chua" <jeff.chua.linux@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200801070000.02943.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200710141556.22613.plr.vincent@gmail.com>
	<20080102222238.GA13898@thorin> <200801051141.17390.okuji@enbug.org>
	<200801070000.02943.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [non-finalised patch] reiserfs handling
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
X-List-Received-Date: Mon, 07 Jan 2008 05:28:47 -0000

On Jan 7, 2008 7:00 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:

> So I have worked with Vincent on the reiserfs support today. Now it's somehow
> working, although I didn't test it very much.

It's working fine here with reiserfs.

Thanks,
Jeff.


