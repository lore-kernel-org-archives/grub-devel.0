Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HIYFN-0006TD-Ru
	for mharc-grub-devel@gnu.org; Sat, 17 Feb 2007 17:41:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HIYFM-0006SW-1E
	for grub-devel@gnu.org; Sat, 17 Feb 2007 17:41:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HIYFK-0006Ro-Bp
	for grub-devel@gnu.org; Sat, 17 Feb 2007 17:41:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HIYFK-0006Rk-6n
	for grub-devel@gnu.org; Sat, 17 Feb 2007 17:41:34 -0500
Received: from nz-out-0506.google.com ([64.233.162.227])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HIYFJ-00037p-Rz
	for grub-devel@gnu.org; Sat, 17 Feb 2007 17:41:34 -0500
Received: by nz-out-0506.google.com with SMTP id s1so1182950nze
	for <grub-devel@gnu.org>; Sat, 17 Feb 2007 14:41:33 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=STFlGwdiBmXs4wu16UoAAShzbB8/MWgkGhmL2NK5zVoK9NsKlJ9ESievdhDfMxyADBgNJ4RaEnM1/wWW7Dtk79DOvOCOEdVvI7pObQhdABWv6eN6ayDY1kqIUuSE1bKPmW6/Gh5h84QSvncqRI6fyRBrJqXdEiaYP9KQ4xHa7hI=
Received: by 10.64.242.5 with SMTP id p5mr7159315qbh.1171752093247;
	Sat, 17 Feb 2007 14:41:33 -0800 (PST)
Received: by 10.64.125.13 with HTTP; Sat, 17 Feb 2007 14:41:33 -0800 (PST)
Message-ID: <9f50a7a00702171441y41550ed5pf9b0d754c39b3c9f@mail.gmail.com>
Date: Sat, 17 Feb 2007 16:41:33 -0600
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87odnzlczs.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <9f50a7a00702102327j239243a9k47a66ba5cc187e36@mail.gmail.com>
	<87odnzlczs.fsf@xs4all.nl>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: grub config file reading is busted in CVS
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
X-List-Received-Date: Sat, 17 Feb 2007 22:41:36 -0000

I will try it out and get some output from it.

On 2/12/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> "Jerone Young" <jerone@gmail.com> writes:
>
> > Trying to get grub to read from grub.cfg file with the current code in
> > CVS appears to be busted.  Release 1.95 works fine and can read the
> > grub.cfg file without a problem automatically. But with code in CVS it
> > nolonger reads it automatically (meaning no nice bootup menu), and if
> > you do read it in via the "configfile" command you get to the menu,
> > BUT it will not load the kernel from the configuration (this config
> > file works fine with 1.95 release). If you try and load from the menu
> > you get "error: You need to load the kernel first.". Any ideas what
> > may be causing this in CVS, is there active development on some pieces
> > not yet done ?
>
> It is very likely my latest commit broke some things.  I did change
> code related to all this.
>
> Can you reproduce this somehow using grub-emu?
>
> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


