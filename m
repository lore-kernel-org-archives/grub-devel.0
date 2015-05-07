Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YqNL4-0004mW-3Q
	for mharc-grub-devel@gnu.org; Thu, 07 May 2015 11:03:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52070)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YqNL1-0004lj-CN
	for grub-devel@gnu.org; Thu, 07 May 2015 11:03:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YqNKx-0002Ru-DF
	for grub-devel@gnu.org; Thu, 07 May 2015 11:03:47 -0400
Received: from mail-qk0-x233.google.com ([2607:f8b0:400d:c09::233]:35024)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YqNKx-0002Rq-9M
	for grub-devel@gnu.org; Thu, 07 May 2015 11:03:43 -0400
Received: by qkhg7 with SMTP id g7so29116097qkh.2
	for <grub-devel@gnu.org>; Thu, 07 May 2015 08:03:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=+VodSRis7GWOT+j2wyOQSpHAkGFJYyYzHo3o4J6qKnQ=;
	b=WgyJIBaUCT/KC7lAzsLZHEtjruYAEZABIFRo/Cn43VQochJ/CMjoO6lY+tR0N+Wzc0
	tdtyzkebCfK9ttJm/gSeIiyctawr93dvNBXgxAFBoQZQ76710NG1Xdfed7Zd1vGV9dmc
	76EimwEih/hNW1VYuCTtntmm2qMZGMdLyiFyYkp8eSfztpHlYZDEjxqVvG1AcW8Spq76
	veMO8RgTz2MbqJ+hSOPTwtCej7MuUvQ+e7neiJwH6DQiH5re88/dqteONiNfC0afYvQd
	NYHz3f2DzIgzz6T+Z5z08z67lA9NMm3IJrPbQaFEtYDUjyu66PFiBUj7ne5xWe4k2m8W
	hiXw==
MIME-Version: 1.0
X-Received: by 10.140.194.141 with SMTP id p135mr5985016qha.44.1431011022954; 
	Thu, 07 May 2015 08:03:42 -0700 (PDT)
Received: by 10.140.142.79 with HTTP; Thu, 7 May 2015 08:03:42 -0700 (PDT)
In-Reply-To: <554B7DBA.8060501@gmail.com>
References: <20150429151011.GA5931@aepfle.de>
	<CAEaD8JPbMYh38oT0NXkjh+tjJ8PfeeLCL9HrK82W1jzpvVqURg@mail.gmail.com>
	<20150429153527.GA12448@aepfle.de>
	<CAEaD8JPqbhSLWTPOTxCRJ_k9gYpH61OCK8nbXUhJzrPwuyfY+w@mail.gmail.com>
	<20150429154801.GA7715@aepfle.de>
	<CAEaD8JNkLUg5_k-VEerK39kyPVAuLBHEL93BryyiCVu7EwzRkg@mail.gmail.com>
	<20150429162800.GA32494@aepfle.de>
	<CAEaD8JONcdttsSYvNYNLEXedCqnGti8aMY2Hu+W9DQXaZ5h6Xg@mail.gmail.com>
	<20150429164921.GA9393@aepfle.de> <554B7A74.7010404@gmail.com>
	<20150507145426.GA26929@aepfle.de> <554B7DBA.8060501@gmail.com>
Date: Thu, 7 May 2015 18:03:42 +0300
Message-ID: <CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c09::233
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 May 2015 15:03:48 -0000

On Thu, May 7, 2015 at 5:59 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 07.05.2015 16:54, Olaf Hering wrote:
>> On Thu, May 07, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>
>>>
>>>> Sigh..
>>>> There are likely ways to find out where grub was loaded from even on a
>>>> PC, and use that as initial root=3D. In a PV guest no such thing exist=
s
>>>> because itself grub is the firmware.
>>> grub-install already takes this into account.
>>
>> There is no grub-install in that case.
>>
>> We run in circles, and to get out of the loop I have to show code.
>>
> No, you need to show an actual usecase with enough details and
> explanation why the solutions that already exist are inadequate.


The way pv-grub2 is built by distributions now is grub-mkstandalone
with grub.cfg that search several predefined directories for "real"
guest grub.cfg. Passing its location as boot argument would make it
possible to remove these harcdoded locations.

