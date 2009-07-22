Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTfFS-0001RU-AT
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:04:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTfFQ-0001Ph-3o
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:04:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTfFL-0001Lj-As
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:04:55 -0400
Received: from [199.232.76.173] (port=59647 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTfFL-0001Le-6X
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:04:51 -0400
Received: from mail-fx0-f208.google.com ([209.85.220.208]:40259)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTfFK-0007lW-C0
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:04:50 -0400
Received: by fxm4 with SMTP id 4so359657fxm.42
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 10:04:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=w08PZXGSV/Rf34Hx20ZEwquoD9Elm9QYda5n5+wzCQM=;
	b=Lhji3jktv5CwfQMjowKFiXY/AiqBBayTQLIwahDe95Rb5Xkv0ydFnU/p1IRCMGB6qb
	sMPAkbOwf+XS/dA7210v86LzUAwEbg92qmori2GUqQB9wfCuYrydCENJP+Cx8gOplft6
	y/A+AMia5KKQLt67HbV2cDUbdk7epd6ov8IXc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=cGOFIc76sEO5EjcDQRbkJ+bIAinO97ut8BaPXRoJJaGuzB/QCHFjjuBcMFhBA7jVdp
	NzDTIRiW8ZxT8Sny1mqH+JJhVrgkW9NCMDnHgZgkHMn9Ix2uUqO+BCz9/ZiMmtuapnc/
	MkGuX1iyziXuVU5iOurVBBDKSibxkYHttg/HI=
MIME-Version: 1.0
Received: by 10.204.59.14 with SMTP id j14mr1079807bkh.39.1248282289160; Wed, 
	22 Jul 2009 10:04:49 -0700 (PDT)
In-Reply-To: <4A67414C.7080009@redhat.com>
References: <4A67414C.7080009@redhat.com>
Date: Wed, 22 Jul 2009 19:04:49 +0200
Message-ID: <d7ead6de0907221004p45cdac35h930609b6669f4ed3@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-0.97/VFS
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
X-List-Received-Date: Wed, 22 Jul 2009 17:04:56 -0000

On Wed, Jul 22, 2009 at 6:41 PM, Edward Shishkin<edward@redhat.com> wrote:
> (CC linux-btrfs mailing list)
>
> Hello everyone.
>
> Grub-0.97 filesystem interface (read_func, dir_func)
> seems to be poor. Instead of this I would prefer to
> have something like the following:
>
Could you have a look at fs/fshelp.c? It's a generic module of library
functions used by other filesystems and is somewhat similar to what
you describe

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


