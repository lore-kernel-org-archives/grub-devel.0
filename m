Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gljt7-0002Kf-KU
	for mharc-grub-devel@gnu.org; Sun, 19 Nov 2006 05:27:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gljt5-0002J2-Pi
	for grub-devel@gnu.org; Sun, 19 Nov 2006 05:26:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gljt2-0002Fx-7m
	for grub-devel@gnu.org; Sun, 19 Nov 2006 05:26:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gljt2-0002Fq-0q
	for grub-devel@gnu.org; Sun, 19 Nov 2006 05:26:56 -0500
Received: from [66.249.82.234] (helo=wx-out-0506.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gljt2-0001GZ-1t
	for grub-devel@gnu.org; Sun, 19 Nov 2006 05:26:56 -0500
Received: by wx-out-0506.google.com with SMTP id t10so1521702wxc
	for <grub-devel@gnu.org>; Sun, 19 Nov 2006 02:26:54 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=YxbGjVR+uzPvzXJL5Ui5KsfQCMN9Zer703b/251cOPz5HdohX5hq53Y7iDowHyHKGvaYB0el+fF6TZeYSk7QwW+0j6FrTqI162xr8ZGqJd8kBf5u0O1KADnSdAzW++47vS7oejFQAO5/PCEwmk1XRjS6G8XqTlcBgzo3eOFDIdI=
Received: by 10.70.19.20 with SMTP id 20mr7147030wxs.1163932014634;
	Sun, 19 Nov 2006 02:26:54 -0800 (PST)
Received: by 10.70.21.5 with HTTP; Sun, 19 Nov 2006 02:26:54 -0800 (PST)
Message-ID: <3a73d3420611190226k23254d59vd3e6acb189a585be@mail.gmail.com>
Date: Sun, 19 Nov 2006 10:26:54 +0000
From: "Brano Zarnovican" <zarnovican@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <B231B05C-E952-4FA2-8660-0B9964801C92@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1163797845.20484.20.camel@basalt>
	<B231B05C-E952-4FA2-8660-0B9964801C92@gmail.com>
Subject: Re: multiboot2: remove "a.out kludge" requirement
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
X-List-Received-Date: Sun, 19 Nov 2006 10:27:00 -0000

On 11/17/06, Andrei E. Warkentin <andrey.warkentin@gmail.com> wrote:
>
> How about having a custom e_type for ELF images booted by GRUB? Something in

Guys at Xen solved it nicely with custom ELF section. Somewhere in
your OS code you create a section with specific name, bootloader will
be looking for. For multiboot it might look like:

.section __multiboot_v2
        .long MAGIC_THIS
        .long FLAGS_THAT

Header position is exactly defined in ELF which Grub already speaks.
It does not need to be in first 8kB. The downside is that it will make
multiboot ELF-only.

Oh. Did I mention that you can have more than one header in a single image ?
(for non-compatible multiboot versions ;)

BranoZ


