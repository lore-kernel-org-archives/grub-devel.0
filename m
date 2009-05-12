Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M3qSy-0003Fe-Lw
	for mharc-grub-devel@gnu.org; Tue, 12 May 2009 07:48:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M3qSw-0003F1-EC
	for grub-devel@gnu.org; Tue, 12 May 2009 07:48:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M3qSr-0003DU-J5
	for grub-devel@gnu.org; Tue, 12 May 2009 07:48:10 -0400
Received: from [199.232.76.173] (port=33074 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M3qSr-0003DQ-Dx
	for grub-devel@gnu.org; Tue, 12 May 2009 07:48:05 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:42473)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1M3qSr-0004OK-03
	for grub-devel@gnu.org; Tue, 12 May 2009 07:48:05 -0400
Received: by fxm17 with SMTP id 17so3451398fxm.42
	for <grub-devel@gnu.org>; Tue, 12 May 2009 04:48:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=T5u1SoaxDfbiJLBDEh6uO5pYLKAByNrJKw7EJlqGgS4=;
	b=V8LPigClQ6/zCKeujZiai/Y6uFUnHJ8DXJsOCzxbVaDm5VxSKbtIvWpsWHulWfXjhh
	XD4CqQ6d2mlRnt/qHbsME+PJU83vSGd8ElnOStIqWLSDnHRK7XrThpZ/oJGK85C3ht45
	m8S+Ziu34CWHJNMfDyGZeb9IGhd5eYmOb7oc8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=IT3DeCBFpYYYpl4EISqEPSPb9VuqvfMbZOYxNnGOLdfm+JK7tCjXf83qSUkymF9Teb
	KXhj/nzGmVKZHM/woeiIuO49F8ByODvcpbPBl/puI+YQO5ZL3f0q0U53LU34GK2CAAdU
	6Hmow2m/dDMGV6v6bCZsIJ7fVatLxz0sfFFLI=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.31.19 with SMTP id e19mr1812055fge.24.1242128884014; Tue, 
	12 May 2009 04:48:04 -0700 (PDT)
In-Reply-To: <48f46e890905112218yf926cbexa2b4b89ef9d44fc1@mail.gmail.com>
References: <d7ead6de0905100946q561ce8bcgab880b6efcd22d0a@mail.gmail.com>
	<48f46e890905110348u23ca548bh68b068cb4cc9008@mail.gmail.com>
	<d7ead6de0905110930o26f8aa8cu489e5f4f0923e32c@mail.gmail.com>
	<d7ead6de0905110945rf897e8exa7869954ab28dec6@mail.gmail.com>
	<acc911d90905111104m3d976968h16d8e71d30e2e472@mail.gmail.com>
	<d7ead6de0905111854u1583f0daua7ced6083094261f@mail.gmail.com>
	<48f46e890905112023l7411a75s8d3a411d368d430e@mail.gmail.com>
	<48f46e890905112218yf926cbexa2b4b89ef9d44fc1@mail.gmail.com>
Date: Tue, 12 May 2009 13:48:03 +0200
X-Google-Sender-Auth: 2d472639fd57612b
Message-ID: <acc911d90905120448x1ff67deft94e0c0101c77c27a@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Make grub2 compile with Apple's gcc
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
X-List-Received-Date: Tue, 12 May 2009 11:48:10 -0000

it gets started now, but then goes to rescue mode. Possibly I just
forgot to pass some module to grub-mkimage, but don't know which,
cause in addition to configfile I also tried with almost all modules,
but still only rescue mode. any ideas?

On Tue, May 12, 2009 at 7:18 AM, Peter Cros <pxwpxw8@gmail.com> wrote:
> Also good for cross compile=A0 --target=3Di386, running grub32.efi on
> MacBook2,1.
>
> On Tue, May 12, 2009 at 1:23 PM, Peter Cros <pxwpxw8@gmail.com> wrote:
>>
>> All good now, with the addition of grub-mkimage.c prefix workaround and
>> apple2.diff. (grub2 rev2202)
>> (x86_64 grub.efi booting ubuntu904 2.6.28-amd64 on MBP4,1).
>>
>>
> --
> Cros (pxw)
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


