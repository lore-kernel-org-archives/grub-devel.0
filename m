Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JpUr0-0008To-R9
	for mharc-grub-devel@gnu.org; Fri, 25 Apr 2008 16:49:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JpUqy-0008Tj-S4
	for grub-devel@gnu.org; Fri, 25 Apr 2008 16:49:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JpUqx-0008Sk-FP
	for grub-devel@gnu.org; Fri, 25 Apr 2008 16:49:08 -0400
Received: from [199.232.76.173] (port=55014 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JpUqx-0008Sh-9A
	for grub-devel@gnu.org; Fri, 25 Apr 2008 16:49:07 -0400
Received: from ti-out-0910.google.com ([209.85.142.185])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JpUqw-0006jA-Ov
	for grub-devel@gnu.org; Fri, 25 Apr 2008 16:49:07 -0400
Received: by ti-out-0910.google.com with SMTP id a20so1376088tia.10
	for <grub-devel@gnu.org>; Fri, 25 Apr 2008 13:49:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=nyUaxtfgFQvsE5le7JnjYoxUGwTd2DZVtuh1XanYuM0=;
	b=rD3awbwsg28Mml1MrrOdsVP/bOsk0S7NTEUHnR16b6ZxI9XX3WdfZHG81CZxybf1fTMdMGhN6YwXqGgdPl129OAfpXqBkWiN47rNYQKhpSvogbpn5VwUQ5BZTjXsi1wA+tB4Y6O6MMmppEGNo8yQaPw3V8qSWlgAs0jxduzs8r8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=IX2lV6qGw3OJfoTppX3qdPdTItqADyXC+EHt6sec+93RnqW8K1OzzHECzcwhikArH2zQgEgrhGy8UQW+Z1ncTVFAmdWV6JLYqRQ0VzWugVeJNkMmX/NUjZdfX1tYk9FTA/uBBC6oUoYGKLtx88l3r2qEBGZrb00xwTFeN+fTw20=
Received: by 10.110.84.2 with SMTP id h2mr201077tib.43.1209156544308;
	Fri, 25 Apr 2008 13:49:04 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Fri, 25 Apr 2008 13:49:04 -0700 (PDT)
Message-ID: <ca0f59980804251349x3cff666cmb7c3961532a617ae@mail.gmail.com>
Date: Sat, 26 Apr 2008 04:49:04 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <138796508@web.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <138796508@web.de>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub2: symlink on reiserfs: error: file not found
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
X-List-Received-Date: Fri, 25 Apr 2008 20:49:09 -0000

On Thu, Apr 24, 2008 at 5:38 PM, Christian Meyer <c2h5oh@web.de> wrote:
> Robert Millan <rmh@aybabtu.com> schrieb am 24.04.2008 10:17:32:
>
> > On Tue, Apr 22, 2008 at 11:34:38PM +0200, Christian Meyer wrote:
>  > > Bean <bean123ch@gmail.com> schrieb am 26.02.2008 06:37:47:
>  > >
>  > > > Ok, i found the bug, symbol link name in reiserfs is not null-ended,
>  > > > so we need to add 0 at the end of string:
>
>
> > > I cannot confirm that the bug is gone
>
>
> > Please provide a filesystem image where we can reproduce this
>
>  Here it is:
>  http://chbmeyer.de/image.reiserfs.gz
>
>  created with:
>  cp -dp /vmlinuz /mnt/
>  cp -dp /initrd.img /mnt/
>  echo "testfile 1" > /mnt/boot/vmlinuz-2.6.18-6-k7
>  echo "testfile 2" > /mnt/boot/initrd.img-2.6.18-6-k7

Hi,

I just test your image using qemu and it works well, are you sure it's
not working on your side ?

-- 
Bean


