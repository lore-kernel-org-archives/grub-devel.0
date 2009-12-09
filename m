Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIUsQ-0007VN-S3
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 17:19:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIUsP-0007Tm-4f
	for grub-devel@gnu.org; Wed, 09 Dec 2009 17:19:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIUsK-0007Q6-Eq
	for grub-devel@gnu.org; Wed, 09 Dec 2009 17:19:16 -0500
Received: from [199.232.76.173] (port=40505 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIUsK-0007Pu-CJ
	for grub-devel@gnu.org; Wed, 09 Dec 2009 17:19:12 -0500
Received: from mail-gx0-f212.google.com ([209.85.217.212]:36480)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NIUsK-000634-1y
	for grub-devel@gnu.org; Wed, 09 Dec 2009 17:19:12 -0500
Received: by gxk4 with SMTP id 4so11639002gxk.8
	for <grub-devel@gnu.org>; Wed, 09 Dec 2009 14:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=HnVcBRHd16SH+2Pq1eHBvVcWs+djSHCKRZ5J4PmIvAQ=;
	b=lCFB7CmzFipfP6mqCrzRa0hG8imuGkyfHXMuh+4I1MtdnhW2g15FGAhM3GEgbCUEJh
	23zrqrfhZFlSCstX9LJ0DwmzY+BJZM0e6nuUENs20VkimD/x0lIstvY2DuQYDcldVpRg
	NZohCWeUoSToRBjIt8Lmyh1DFmG3V5JPP63+k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=FxGwmYaASd0XtDlAUwWXcN8N1Muc7KJniexMl8UUABX+CX7IsZvLmcDh0gS5B8rmbh
	1xuvM8bHZYvKzhRCykA4mqnVbDE4crnwSFpRJhuqkXQxa8GKxVoT2DLqmmprVy/N9UkG
	vH71N74ov+xBdLUBPKsJKCgG908DBdEYTMUEs=
Received: by 10.151.95.10 with SMTP id x10mr17567642ybl.38.1260397149971;
	Wed, 09 Dec 2009 14:19:09 -0800 (PST)
Received: from ?192.168.0.75? (cpe-66-69-97-231.satx.res.rr.com [66.69.97.231])
	by mx.google.com with ESMTPS id 20sm120248yxe.20.2009.12.09.14.19.09
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 09 Dec 2009 14:19:09 -0800 (PST)
Message-ID: <4B20225C.40807@gmail.com>
Date: Wed, 09 Dec 2009 16:19:08 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B1D3D7E.5000909@gmail.com> <20091207192128.GG6439@riva.ucam.org>
	<20091209215253.GH7093@thorin>
In-Reply-To: <20091209215253.GH7093@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: autogen.sh warnings
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Dec 2009 22:19:17 -0000

Robert Millan wrote:
> On Mon, Dec 07, 2009 at 07:21:28PM +0000, Colin Watson wrote:
>> On Mon, Dec 07, 2009 at 11:38:06AM -0600, Bruce Dubbs wrote:
>>> configure.ac:176: required file `./config.rpath' not found
>>>
>>> The can be fixed by `touch config.rpath`
>> configure does actually run this, so I'd recommend copying the file from
>> gettext or gnulib instead.
> 
> config.{guess,sub} are automatically updated.  Can't config.rpath be
> handled the same way?
> 
> In any case, this warning is harmless AFAICT.

Yes, it is harmless, but removing it is just more professional.  I don't 
have a problem with suppressing specific warnings if they have been 
considered and found inappropriate.

I'm pretty sure config.rpath only exists for ld.  There is is only used
when linking an ELF executable with shared objects.  Since GRUB doesn't 
create any libraries, then it is not appropriate.  An empty config.rpath 
is not unreasonable in this case.

config.guess, config.sub, missing, mkinstalldirs, and install-sh are 
only copied from /usr/share/automake-<version> as a part of automake. 
AFAICT, they are not used in GRUB.  I'm pretty sure they are the same on 
all architectures, but I could be wrong about that.

   -- Bruce



