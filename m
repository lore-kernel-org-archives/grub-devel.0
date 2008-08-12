Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSjWV-0005A5-LW
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 22:22:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSjWT-00057n-SL
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:22:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSjWR-00055w-Iv
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:22:08 -0400
Received: from [199.232.76.173] (port=39959 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSjWR-00055t-Ck
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:22:07 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:2643)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KSjWR-0005pC-33
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:22:07 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1092921tia.10
	for <grub-devel@gnu.org>; Mon, 11 Aug 2008 19:22:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=CIE0S97CEgafhMfilKJ3jUiCZbLbj/JP7oUVhekxG+Y=;
	b=Aa7pe1l4Sg4JBbrECD46EnkiCFpbsH8bT0wM8yAKLuj6QN9fyQy6z7WFlAhKfGq4Yb
	DwWwZ67mcrQwa/T05KxhdM3a8tg5Ol7TnhLsTPEaJy5zGw58mhX+nzUIOelhjt6kHYkc
	Qt2lv1KxpmN1qL0asOsBIh28zV59xAiFKeXn8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=dgwqzR95kiXWAfiwZtNxmlGIFY4J4cFDmTUb4K8HA+DMG/u5AC1L5tc18udKPbAkaU
	dX3bdeXxMipY7k7WuVfLgAk05Ma//dT1iz9OunVY7qQrYv3Ei68rlQBNCutUY1nZ74G+
	Oj6yPl8CYq2pA6jsBKPG7H9VwuXho+rK0uJVs=
Received: by 10.110.109.12 with SMTP id h12mr10394423tic.34.1218507725040;
	Mon, 11 Aug 2008 19:22:05 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 11 Aug 2008 19:22:04 -0700 (PDT)
Message-ID: <ca0f59980808111922k60adb66bv24b11c048da01eb7@mail.gmail.com>
Date: Tue, 12 Aug 2008 10:22:04 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <E00F1A3E59524B7A9AD1F7DED5A09DF8@WINSERVER2008>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48a0e742.34062c0a.1348.ffffe488SMTPIN_ADDED@mx.google.com>
	<E00F1A3E59524B7A9AD1F7DED5A09DF8@WINSERVER2008>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Is romfs supported in Grub2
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
X-List-Received-Date: Tue, 12 Aug 2008 02:22:10 -0000

On Tue, Aug 12, 2008 at 10:07 AM, y.volta <y.volta@gmail.com> wrote:
> romfs is useful for me, so is there any existing mod or functions existed in
> current Grub2?
>
> if no, i'd like to add this mod to Grub2 from previous Grub0.97 patch.
>
> BTW. bean, did you have any plan to translate some grub4dos' functions to
> grub2 in recentlly?

Hi,

If you mean the "map" command, that may need to wait for a while. But
I'm about to implement the password verification for grub2.

-- 
Bean


