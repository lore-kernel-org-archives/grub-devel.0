Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4el2-0001VA-52
	for mharc-grub-devel@gnu.org; Sun, 01 Nov 2009 13:02:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4el0-0001Tq-LI
	for grub-devel@gnu.org; Sun, 01 Nov 2009 13:02:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4ekw-0001QI-7P
	for grub-devel@gnu.org; Sun, 01 Nov 2009 13:02:26 -0500
Received: from [199.232.76.173] (port=53059 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4ekv-0001Q7-V1
	for grub-devel@gnu.org; Sun, 01 Nov 2009 13:02:21 -0500
Received: from mail-pz0-f192.google.com ([209.85.222.192]:52124)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1N4ekv-0007LO-D9
	for grub-devel@gnu.org; Sun, 01 Nov 2009 13:02:21 -0500
Received: by pzk30 with SMTP id 30so2993298pzk.24
	for <grub-devel@gnu.org>; Sun, 01 Nov 2009 10:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=PwOVwegefk97suVck1b5ZZ6vbPcHpzKCtNq22MXL6KA=;
	b=B+ZVYrn5J+hg7giaeETaFXpx7t7ccAWVhxcPJo1cY93c1zABViLghJNZUocEjBqM3D
	sf9vATkt25VXwtczH9MN5nKWbwvgooGsjB5nL+8oc0NWoglB2ohFXAzHcAdiTe1JL5dn
	Z2IjjsDXPchCokWqHxpNEfbG8XBPDgMiIG1Oc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=b5e7vwRid7dc5KHu9Xm6udBdjuIIyBq0G3h08BNOqevzT210RuaVJ/oa25XHbjOe4c
	XOGBg/S/v+EbenXk7+z4wsf+9aWN5QNaNnJDCFWAArj08sRQgEkbumtuKt3TZEA3MZ/2
	9wYHJHahqZIdZH8nFLVWA/T4MZ1Qu3lIaSTUQ=
MIME-Version: 1.0
Received: by 10.142.121.3 with SMTP id t3mr398217wfc.246.1257098540388; Sun, 
	01 Nov 2009 10:02:20 -0800 (PST)
In-Reply-To: <1257098402.3407.3.camel@fz.local>
References: <d019d53c0911010928o2f1628e9v2f3168198491e1ae@mail.gmail.com>
	<1257098402.3407.3.camel@fz.local>
Date: Sun, 1 Nov 2009 23:32:20 +0530
Message-ID: <d019d53c0911011002y48536513x572947c4071016ed@mail.gmail.com>
From: BVK <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: bzr trunk failed to build from separate build directory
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
X-List-Received-Date: Sun, 01 Nov 2009 18:02:26 -0000

On Sun, Nov 1, 2009 at 11:30 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Solution is to add `-I$(srcdir)/include' to TARGET_CPPFLAGS in Makefile
> or Makefile.in and call configure again


Thanks.


-- 
bvk-chaitanya


