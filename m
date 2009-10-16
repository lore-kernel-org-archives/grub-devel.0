Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MypQf-00089u-O4
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 12:13:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MypQd-00087O-Tv
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:13:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MypQZ-00080K-60
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:13:19 -0400
Received: from [199.232.76.173] (port=46734 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MypQZ-0007zv-14
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:13:15 -0400
Received: from mail-px0-f191.google.com ([209.85.216.191]:40344)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MypQY-0007tK-6l
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:13:14 -0400
Received: by pxi29 with SMTP id 29so1741246pxi.14
	for <grub-devel@gnu.org>; Fri, 16 Oct 2009 09:13:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=3mzb7zwSMoHVQnrNlT3rm5tf53GMlJ0r30ueucRyjo4=;
	b=W+doEGWndxyO5gyOkur8mQYl4M0r60oa4+TOjYtEjpLCo8jD28E39qrsMEt66VZrdG
	4vpUslsMEU354+DDpb/2sa1vxDfAQbI7EGS1hfwXEXg6KoawwDOb1jaukG+BYaEioDtR
	Tk+hhY08iURVxEmBL5WAChPONS+DMgbBYxaZg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Y2c0Ecus0fMhFFfkQJhuMoVLrSP1bHoo6mdq3mAiVtvZlg+t/65YHfl+65y0R6VQ/Z
	w+n5a5x02T5GC/Xs1XhUn1Ef6PWRVTyzfTueIloseNaEJiL2GioS46L++2dTPQxUk13j
	KdX7bkigPUpUrsBuJQZ7Ey3dDgyffc+o7a4gA=
MIME-Version: 1.0
Received: by 10.140.141.21 with SMTP id o21mr67821rvd.292.1255709593301; Fri, 
	16 Oct 2009 09:13:13 -0700 (PDT)
In-Reply-To: <4AD8909E.4080207@gmail.com>
References: <ca0f59980910160745t5a7bd7f2n2120a257cbe13402@mail.gmail.com>
	<4AD8909E.4080207@gmail.com>
Date: Sat, 17 Oct 2009 00:13:13 +0800
Message-ID: <ca0f59980910160913o32707807ia1b62d3e195adab@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] Support PXE option and new command pxecfg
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
X-List-Received-Date: Fri, 16 Oct 2009 16:13:20 -0000

On Fri, Oct 16, 2009 at 11:26 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Hello. Could you send this as a patch?

Hi,

This function depends on my menu branch, it can't be applied to svn
head, so patch file is not very useful.

> Bean wrote:
>> Hi,
>>
>> Extends pxe command:
>>
>> -i (--info) =A0now shows mac and dhcp options
>> -e (--export) =A0export a dhcp option as grub variable, for example:
>>
>> pxe -e 150
>>
>>
> Why can't this be exported unconditionally on pxe system startup?

Right, perhaps we can export PXE_IP, PXE_MAC and PXE_150 by default,
but this function is also useful in case we need to use other string
option.

>> Set variable PXE_150 to the value of dhcp option 150, you can then use
>> command like source to load it:
>>
>> source ${PXE_150}
>>
>> New command pxecfg, which allows you to run a command based on current i=
p/mac:
>>
>> pxecfg /pxe.txt
>>
>>
> What's wrong with standard if? I would prefer to extend "if" if
> necessary rather than having ad-hoc command for every condition (later
> is inexpandable)

IIRC the test command can't compare partial string.

>> Here is an example config file:
>>
>> pxe {
>> =A0 ip {
>> =A0 =A0 192 {
>> =A0 =A0 =A0 168.2 {
>> =A0 =A0 =A0 =A0 command =3D "echo ip 192.168.2.*"
>> =A0 =A0 =A0 }
>>
>> =A0 =A0 =A0 169 {
>> =A0 =A0 =A0 =A0 command =3D "echo ip 192.169.*.*"
>> =A0 =A0 =A0 }
>>
>> =A0 =A0 =A0 command =3D "echo ip 192.*.*.*"
>> =A0 =A0 }
>> =A0 }
>>
>> =A0 mac {
>> =A0 =A0 00-0c-29-1a {
>> =A0 =A0 =A0 command =3D "echo mac 00-0c-29-1a-*-*"
>> =A0 =A0 }
>>
>> =A0 =A0 command =3D "echo mac *-*-*-*-*-*"
>> =A0 }
>> }
>>
>> The config file should be self-explaining, you can use \n to specify
>> multiple line of commands:
>>
>> command =3D "linux /vmlinuz\ninitrd /initrd\nboot"
>>
>> Source is at http://github.com/bean123/grub/, master branch.
>>
>>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


