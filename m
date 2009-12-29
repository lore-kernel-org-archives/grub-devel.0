Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NPTF2-0004NK-Tk
	for mharc-grub-devel@gnu.org; Mon, 28 Dec 2009 22:59:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NPTF0-0004Ll-0U
	for grub-devel@gnu.org; Mon, 28 Dec 2009 22:59:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NPTEv-0004Ks-Mu
	for grub-devel@gnu.org; Mon, 28 Dec 2009 22:59:25 -0500
Received: from [199.232.76.173] (port=46773 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NPTEv-0004Km-F7
	for grub-devel@gnu.org; Mon, 28 Dec 2009 22:59:21 -0500
Received: from mail-fx0-f228.google.com ([209.85.220.228]:43493)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NPTEv-0006gE-6W
	for grub-devel@gnu.org; Mon, 28 Dec 2009 22:59:21 -0500
Received: by fxm28 with SMTP id 28so2203250fxm.26
	for <grub-devel@gnu.org>; Mon, 28 Dec 2009 19:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=UrGH16jzgygZMh1G+UbJJ7YuCphJMN2Q2pUccHyJhzg=;
	b=aP3cECJb3m4mqsR1II2g263Oj8RWe5KMl8iIhKohNm72M8aoAHjN/Cbg/uftbKHuCn
	/ln66T1RAioW1+f00EH6dH2/1IIh4a9nchStJ9SuHygdbH3IOQn4rgCtSwd3m3vnlc2X
	IdAaIIZlHeOAcyxQMCWZaoOg7k+ar8QX/fxJU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=N7HW+FjV615VOmabkl23pjDJ6iNDgmoiiLP8kJIK5J/2pAFvCkgTZRL+VNCYNHw8DC
	zEfnIu+9boms1tfGvPv0YVd1JG9ocAhgDAyyXthrSM07vxbDZ2TOOnTedjGchipGjQqS
	VnbQooqB4zP1WUQft4NRc8TtnUntbiRBDkKF8=
MIME-Version: 1.0
Received: by 10.239.138.23 with SMTP id n23mr1785471hbn.154.1262059159346; 
	Mon, 28 Dec 2009 19:59:19 -0800 (PST)
In-Reply-To: <1262056863.6037.106.camel@debian>
References: <1260523561-19086-1-git-send-email-yi.zhu@intel.com>
	<20091224212119.GI12122@thorin> <1261983314.6037.84.camel@debian>
	<4B392B6E.2060807@isaac.cedarswampstudios.org>
	<1262056863.6037.106.camel@debian>
Date: Mon, 28 Dec 2009 21:59:19 -0600
Message-ID: <2e59e6970912281959q38ea1876qedad4acd85ce3984@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: ml@isaac.cedarswampstudios.org, rmh@aybabtu.com
Subject: Re: [PATCH] Backup old boot sectors before installation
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
X-List-Received-Date: Tue, 29 Dec 2009 03:59:26 -0000

On Mon, Dec 28, 2009 at 9:21 PM, Zhu Yi <yi.zhu@intel.com> wrote:
> On Tue, 2009-12-29 at 06:04 +0800, Isaac Dupree wrote:
>> > Option 1~3 requires the recover has the knowledge of the backup file
>> > format somehow, but a simple dd is enough for option 4. What do you
>> > think?
>>
>> If the partitioning had been changed in the mean time, 4 would overwrite
>> it with the older values. Similar problem for a weird setup with
>> partitions in between (I dunno, might be possible with GPT or other
>> weirdness).
>
> Good point.
>
>> I think option 2 or 3 is soundest. =C2=A0Option 2 would have three separ=
ate
>> files of information, (right?), and there must be a pretty
>> straightforwards `dd` option to skip to the correct start position.
>> Option 3 would omit the "start position" file... but that file is really
>> cheap, maybe we'd better keep things simple for restorers and stick with
>> three separate files.(Or, we could do something weird like putting
>> start-position somewhere in the filename of the backup.)
>
> This requires the restorer to understand the role of each of the 3 (or
> 2) files and use `dd' twice with correct options. So an important thing
> is, we need to document this somewhere. And I think the best place is to
> "document" it in the grub-install script. Because this will enable the
> not-so-advanced user to recover her boot sectors easily as well.
>
> If we decide so, we go back to option 1 (my original implementation).
> Because the backup file format is not important any more as it is
> totally transparent to the restorers. Am I right?

Another option would be to start the backup file with "#!/bin/sh" ...

>
> Thanks,
> -yi
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


