Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IKG34-000150-BT
	for mharc-grub-devel@gnu.org; Sun, 12 Aug 2007 12:12:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IKG32-00014u-Iw
	for grub-devel@gnu.org; Sun, 12 Aug 2007 12:12:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IKG30-00014i-7j
	for grub-devel@gnu.org; Sun, 12 Aug 2007 12:12:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IKG30-00014f-1z
	for grub-devel@gnu.org; Sun, 12 Aug 2007 12:12:10 -0400
Received: from mu-out-0910.google.com ([209.85.134.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1IKG2z-0000zJ-Nj
	for grub-devel@gnu.org; Sun, 12 Aug 2007 12:12:09 -0400
Received: by mu-out-0910.google.com with SMTP id g7so1420957muf
	for <grub-devel@gnu.org>; Sun, 12 Aug 2007 09:12:08 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=VpfTDHmTM7+FYGwMjfQKPyVfBxatAgcJaRsPxq3jjsDYB95pAO56vS7xo2Pes+I1+8et9+Lna/ummZLFlWfLJv64iO+6DQrw1l4COtkNzGpRmi5ea+SxNlxdTa9ZQi/nZRRj8M+aJWx3ZRyvpCSvR+Hu024vZIYC//NNqdLjhgk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tBa/F7diEuSGS33/fgltEoLh+xnxEtR52GAPr/5fr9ZtlKymUTgF3e8AN42AHPk529PcHCX6paJ4sjXtnpo5Uh61xYUW98tWPD1wGQrKADIOmS2BaX0fxQYQiRolFy6CKdB1uQ/qvqI+VaKoTWk2/KjL7HAlTSdGikKzG9+WYnY=
Received: by 10.86.1.1 with SMTP id 1mr3651975fga.1186935127721;
	Sun, 12 Aug 2007 09:12:07 -0700 (PDT)
Received: by 10.86.91.3 with HTTP; Sun, 12 Aug 2007 09:12:07 -0700 (PDT)
Message-ID: <8c0c43de0708120912u5d5f79een814e10801f87b5a3@mail.gmail.com>
Date: Sun, 12 Aug 2007 12:12:07 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070812144125.GB2260@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0708120719u7f233aa3l6d0be015fd23f7a2@mail.gmail.com>
	<20070812144125.GB2260@aragorn>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: rescue mode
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
X-List-Received-Date: Sun, 12 Aug 2007 16:12:12 -0000

On 12/08/07, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Aug 12, 2007 at 10:19:14AM -0400, Alex Roman wrote:
> > Is there any way to find out what is causing GRUB2 to enter rescue mode?
>
> I generally try to get normal.mod loaded by hand, and in the process usually
> something preventing that is found, which reveals the cause.

OK, I added normal.mod to the modules going in the grub-mkimage
generated image and it doesn't go into rescue mode anymore... Guess I
forgot about normal.mod...

I'll post another post with the real problem here (for organization)...

-- 
Alex Roman <alex.roman@gmail.com>


