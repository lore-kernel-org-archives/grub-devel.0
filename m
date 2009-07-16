Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRVem-0000pG-9D
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 14:26:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRVej-0000kF-2B
	for grub-devel@gnu.org; Thu, 16 Jul 2009 14:26:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRVee-0000co-5N
	for grub-devel@gnu.org; Thu, 16 Jul 2009 14:26:08 -0400
Received: from [199.232.76.173] (port=36417 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRVed-0000ca-Q7
	for grub-devel@gnu.org; Thu, 16 Jul 2009 14:26:03 -0400
Received: from mx20.gnu.org ([199.232.41.8]:62514)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MRVed-0004Z9-BM
	for grub-devel@gnu.org; Thu, 16 Jul 2009 14:26:03 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRVeb-0007bY-9i
	for grub-devel@gnu.org; Thu, 16 Jul 2009 14:26:01 -0400
Received: by ewy17 with SMTP id 17so205017ewy.42
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 11:25:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=RPReFMa0PrAZztBTkHNLM+2xzsjpjsyrKmG9tdXYOto=;
	b=LmiYMoThLbYNpufkqjwEYgtH8u5rjR67oskZtN7nQqvW2p/JyEoceoXDVSd1ZR9cpm
	uAGL208Mn8UsA4Jzgwh/CaW4qneRVqDM8wf+CKhSwcl6rMeNRNj9qcEl7KIV7frmmFVb
	sRvZkz/u/NjXG3qMi5pDUj0tHnwH5knsjdZR0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZvTAmCuzf9JkDbrBWjGz7f/kS4Vce7v7Eu9tI4PiWt4+CCgWtUaGYNz1jL2SCjbwiG
	PxW6XTwaIaCxStDgikv6/Ebsk5Qr7EWEqW+dfZRyuT6VDr46cHXouc7VA/Wp/ROEOljV
	rea3mjgsNtS2nwkbSfUaOx86UgVKiS+MG0ZjU=
MIME-Version: 1.0
Received: by 10.210.131.6 with SMTP id e6mr76850ebd.63.1247768759341; Thu, 16 
	Jul 2009 11:25:59 -0700 (PDT)
In-Reply-To: <844C0E3A-87BD-4982-9249-520A2B8F431A@zetam.org>
References: <844C0E3A-87BD-4982-9249-520A2B8F431A@zetam.org>
Date: Thu, 16 Jul 2009 20:25:59 +0200
Message-ID: <d7ead6de0907161125u6e64e54bheb0a2ac5cd9ca542@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Support for OSX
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
X-List-Received-Date: Thu, 16 Jul 2009 18:26:09 -0000

Hello

On Thu, Jul 16, 2009 at 7:45 PM, Yves Blusseau<blusseau@zetam.org> wrote:
> Hi,
>
> here's a patch so grub-setup can be compiled and work on MacOSX.
>
There are stylistic problems with your patch. For the overview of our
style see http://www.gnu.org/prep/standards/
Your tabulations are wrong. Use emacs (recommended) or at least make
sure your editor creates correct identations.
We don't use // style comments. Use /* */
What is the reason of discarding const on p
> The only problem remaining is trampoline (nested functions), because OSX
> don't want
> to execute code in the heap.
Could you document on the wiki how to disable stack protection on Darwin/OSX?
>
> Best Regards
> Yves Blusseau
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


