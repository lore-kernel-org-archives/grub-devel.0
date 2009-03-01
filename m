Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ldr6y-00026R-U3
	for mharc-grub-devel@gnu.org; Sun, 01 Mar 2009 14:14:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ldr6x-000260-ER
	for grub-devel@gnu.org; Sun, 01 Mar 2009 14:14:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ldr6v-00025Y-79
	for grub-devel@gnu.org; Sun, 01 Mar 2009 14:14:02 -0500
Received: from [199.232.76.173] (port=40892 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ldr6v-00025V-4d
	for grub-devel@gnu.org; Sun, 01 Mar 2009 14:14:01 -0500
Received: from ti-out-0910.google.com ([209.85.142.185]:52266)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ldr6u-0007D7-BP
	for grub-devel@gnu.org; Sun, 01 Mar 2009 14:14:00 -0500
Received: by ti-out-0910.google.com with SMTP id j3so2497165tid.10
	for <grub-devel@gnu.org>; Sun, 01 Mar 2009 11:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=nkLRdJo1SnaoyNXhdzk+No7ezFTZ7fZnhsviWf0pUl8=;
	b=lC3my99MVdz/iV7oVrAe7EgXJdyabxSqub4l0h4YUKpe+zsbx+8aLfVncq9bXhNlTO
	p/BJaFe8+2rwg9LKR1uv/ULgUCZOLE3UMGaFuXdHaCUXmn3QRNAIYJLSS9yANTFRt8dT
	NzwTosDdUYNLQbXrTVCYaUspVQExm+x0hZ34E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=SyC+1A0LnG6qsagkvBbxAi3fHvT3EsGjJdNnEenITKU7luFbVkEEJ/QtNxegbBCDys
	XRjftMOUDX2xYPh3E8a2OdBrGMjHt5cUXr8nR+gNVZ1KbPgOtA7wtElqq6PYfhOCxJYT
	AX+3wDsIe78p7zQmRC4N5EtnwFLu6KWlhhAnI=
MIME-Version: 1.0
Received: by 10.110.33.15 with SMTP id g15mr7403816tig.58.1235934838513; Sun, 
	01 Mar 2009 11:13:58 -0800 (PST)
In-Reply-To: <49AAB6E6.2080805@gmail.com>
References: <49AAB6E6.2080805@gmail.com>
Date: Mon, 2 Mar 2009 03:13:58 +0800
Message-ID: <ca0f59980903011113i2744f417ud5e805a835283c80@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] FAT, UFS and mtime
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
X-List-Received-Date: Sun, 01 Mar 2009 19:14:03 -0000

On Mon, Mar 2, 2009 at 12:25 AM, phcoder <phcoder@gmail.com> wrote:
> Hello all. It seems that gcc has trouble with -m32 when structure is passed
> as argument. So I replaced that part by a pointer. Also I made some
> improvements to ufs code to support solaris branch of ufs. I tested it also
> with freebsd and netbsd's branch and it works fine on it too.
> As my 3 FS patches: mtime, FAT and UFS are interdependent I submit a patch
> with all 3 features. If it's really necessary I can split them but it
> requires a lot of unnecessary work

Hi,

Please don't merge patch, it makes it harder to track down bugs later.

Also, perhaps you should keep datetime.c as it is. I'm planning to
split the normal mode into separate components, it'd be nice if you
don't add files to the normal directory.

-- 
Bean


