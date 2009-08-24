Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mfcpf-0005nG-SC
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 12:55:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mfcpe-0005kj-AR
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:55:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfcpZ-0005c3-FG
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:55:45 -0400
Received: from [199.232.76.173] (port=41932 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfcpZ-0005bl-82
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:55:41 -0400
Received: from rv-out-0708.google.com ([209.85.198.242]:39269)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MfcpY-00053n-K5
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:55:40 -0400
Received: by rv-out-0708.google.com with SMTP id f25so1079571rvb.6
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 09:55:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=/GHv+FY9eZreRUyVuGw9gkV+V37Zvf69WvV4FVZ1WKQ=;
	b=e+/ruk6RK5n32vTXahzNBAj44vvoWnzgCyOg3QkteCED4WKEzD811TKPVrYgi7oiEs
	WpOAb/gh84CeTwRAYxEBGi0DYLi73EVyE0+LSsSm3M+3tWGkjLxWjtQg9D86kGnZjyAf
	I5ksQRkLWoJ74Mn+FkeeAX3a7zOqv7Ue59fJY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=AY9ehhAeTyeOcFFK4/FeZjdnkR20tp/VlX8idem3MErBqo2tPiIn5GpOlizkTNGnWd
	zm0V/N56WLSValbZLtLkpqCK4WfrsmSGoubJNBNpW+hD8vQSyUIe2G2SYDu5AuX/qsCQ
	AwLhjtwZG6OvUvyvunr3Y6zRn9vh28oCFjevE=
MIME-Version: 1.0
Received: by 10.140.140.3 with SMTP id n3mr2257229rvd.269.1251132939496; Mon, 
	24 Aug 2009 09:55:39 -0700 (PDT)
In-Reply-To: <ca0f59980908240928h2f1820d9iff86686ac1d6a889@mail.gmail.com>
References: <ca0f59980908160020r481bc660k21f10df2279aca7c@mail.gmail.com>
	<20090817134639.GJ32551@thorin>
	<ca0f59980908180626y644dd5b9idc64e0f424fb11ba@mail.gmail.com>
	<20090819152224.GD7859@thorin> <20090823110755.GN4130@thorin>
	<20090823111005.GA7578@thorin>
	<ca0f59980908240928h2f1820d9iff86686ac1d6a889@mail.gmail.com>
Date: Tue, 25 Aug 2009 00:55:39 +0800
Message-ID: <ca0f59980908240955r1dd79c35jebec557b598c87ec@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] FB driver for EFI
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
X-List-Received-Date: Mon, 24 Aug 2009 16:55:46 -0000

Hi,

BTW, with this latest driver, it's possible to start Colin's graphics
menu on EFI. I've re-packaged the configure files for EFI and post it
at:

http://grub4dos.sourceforge.net/gfxmenu.zip

On Tue, Aug 25, 2009 at 12:28 AM, Bean<bean123ch@gmail.com> wrote:
> Hi,
>
> Update: Add double buffer support for efi fb.
>
> --
> Bean
>
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
>



-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


