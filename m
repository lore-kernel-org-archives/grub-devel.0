Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LijOe-0002wO-7l
	for mharc-grub-devel@gnu.org; Sun, 15 Mar 2009 02:00:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LijOb-0002vN-TF
	for grub-devel@gnu.org; Sun, 15 Mar 2009 02:00:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LijOW-0002uW-HW
	for grub-devel@gnu.org; Sun, 15 Mar 2009 02:00:24 -0400
Received: from [199.232.76.173] (port=58995 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LijOW-0002uK-0E
	for grub-devel@gnu.org; Sun, 15 Mar 2009 02:00:20 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:4466)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LijOV-0001oF-80
	for grub-devel@gnu.org; Sun, 15 Mar 2009 02:00:19 -0400
Received: by ti-out-0910.google.com with SMTP id j3so596641tid.10
	for <grub-devel@gnu.org>; Sat, 14 Mar 2009 23:00:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=2OvFPt95OHY1ZGaUlccW/++baQaoSD9KfPErdUHiATY=;
	b=gMzEtut5iaRl/amy08quVR9Ro+I63siBsJA0hQgKDC6MCM5WZvbz8EZZh7AORh4y+T
	L7VGK1eOYd0U286Mu9zaYdNydwtjNYwruhuS0OF0jMdGTZnxQ7hee1Lt/IQru1wsZ8Dq
	kuutIcF2DbOKuQc9dVZr2LP5AFkQTXZ0Es8yI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=S92EkayH6X5gqSMwJWga7Cvl7xkDaIV/ux5GgG3B3ZjBA8IjLrVpCEghzePXHqRqGz
	8ZYNJeK6/IukBaYu2A6g3/e2azNiaFjyYUqD0+Ju1ECSGEtbY8YBxL9T2Jy5acRPgEMd
	WBMehkqqG54xbD7NwomDG3AFOyPNTGN6uGnFk=
MIME-Version: 1.0
Received: by 10.110.31.5 with SMTP id e5mr5113916tie.35.1237096817442; Sat, 14 
	Mar 2009 23:00:17 -0700 (PDT)
In-Reply-To: <200903150627.34301.okuji@enbug.org>
References: <ca0f59980903140916i62deb797va96a7b0caee098d7@mail.gmail.com>
	<200903150627.34301.okuji@enbug.org>
Date: Sun, 15 Mar 2009 14:00:17 +0800
Message-ID: <ca0f59980903142300q2fdd46b4o8cae3373b3325379@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485ec10185b47fe0465220c2d
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for ext2.c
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
X-List-Received-Date: Sun, 15 Mar 2009 06:00:26 -0000

--001485ec10185b47fe0465220c2d
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sun, Mar 15, 2009 at 5:27 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Sunday 15 March 2009 01:16:23 Bean wrote:
>> Hi,
>>
>> I've discovered a bug in ext2.c, inside grub_ext2_mount. The mount
>> function must return GRUB_ERR_BAD_FS if something goes wrong, because
>> grub_fs_probe would stop as soon as it sees a non-GRUB_ERR_BAD_FS
>> error, thus preventing other fs driver from detecting the correct fs
>> type. This patch fixes the problem.
>
> This patch ignores any kind of failure. That's a problem. If you only convert
> GRUB_ERR_OUT_OF_RANGE to GRUB_ERR_BAD_FS, I agree.

Hi,

Oh right, this one should be ok.

-- 
Bean

--001485ec10185b47fe0465220c2d
Content-Type: application/octet-stream; name="ext2.diff"
Content-Disposition: attachment; filename="ext2.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fsbbhhmp0

ZGlmZiAtLWdpdCBhL2ZzL2V4dDIuYyBiL2ZzL2V4dDIuYwppbmRleCBhYzA3NTdlLi4xYzI5ODg1
IDEwMDY0NAotLS0gYS9mcy9leHQyLmMKKysrIGIvZnMvZXh0Mi5jCkBAIC01NzcsNiArNTc3LDkg
QEAgZ3J1Yl9leHQyX21vdW50IChncnViX2Rpc2tfdCBkaXNrKQogICByZXR1cm4gZGF0YTsKIAog
IGZhaWw6CisgIGlmIChncnViX2Vycm5vID09IEdSVUJfRVJSX09VVF9PRl9SQU5HRSkKKyAgICBn
cnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJub3QgYW4geGZzIGZpbGVzeXN0ZW0iKTsKKwog
ICBncnViX2ZyZWUgKGRhdGEpOwogICByZXR1cm4gMDsKIH0K
--001485ec10185b47fe0465220c2d--


