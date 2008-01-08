Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCEAJ-0003Xz-JK
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 08:06:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCEAH-0003WD-C7
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:06:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCEAF-0003U2-Ca
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:06:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCEAF-0003Tn-2L
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:06:43 -0500
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JCEAE-0003dp-NT
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:06:42 -0500
Received: by py-out-1112.google.com with SMTP id u52so10669474pyb.1
	for <grub-devel@gnu.org>; Tue, 08 Jan 2008 05:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=O1bHqP9nx67e1fswcgUc7y30nIBOGSHySBf+KRhm2/Y=;
	b=EPUJfg/w4t7biOfU8coPk6cIwbKyqrzaeLGV24sEMnjLAPW173sHJz/o1A16GTP0ZM36vBtT97rFdiC5OMoQwt0pMZHGYMdhZbezzSzPsJIhGRPunyGDIfq2jcSJSYKvty9BGu0fNtAa4ZPokSIaEQOFJvI4glWqDmHvo7pUcZ8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=mEZ0SQ93D8na/82c3ce6KGkCnsO2LssVelottsGYQczupYivlDRy7mrJPJzeXYauVE7kGgq6qzaLCBpMk3QuynxqlTplALygmESNF+zVvysOmVPSJDrDyd2f/qEWQ8dHNKofOxTYwLstK+AQgVg0GEN6JzBwu1F2O0v0hLxP+GQ=
Received: by 10.35.91.1 with SMTP id t1mr19677254pyl.5.1199797601200;
	Tue, 08 Jan 2008 05:06:41 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Tue, 8 Jan 2008 05:06:41 -0800 (PST)
Message-ID: <ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
Date: Tue, 8 Jan 2008 21:06:41 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1199797210.7601.3.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: LVM on debian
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
X-List-Received-Date: Tue, 08 Jan 2008 13:06:46 -0000

On Jan 8, 2008 9:00 PM, Martin Braure de Calignon <braurede@free.fr> wrote:
>
> On mar, 2008-01-08 at 13:13 +0100, Robert Millan wrote:
> > Ok, so you have fonts.  What are the color settings?  (run "set" and check
> > for menu_color_* variables)
> set gives the following output :
> ?=1

Here is the problem ! Some command return error code, then the script
is not parsed correctly. this problem can be fixed by my parser patch.

-- 
Bean


