Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0xGn-0002yz-BM
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 08:27:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0xGl-0002xG-LZ
	for grub-devel@gnu.org; Mon, 04 May 2009 08:27:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0xGl-0002wP-0k
	for grub-devel@gnu.org; Mon, 04 May 2009 08:27:39 -0400
Received: from [199.232.76.173] (port=56622 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0xGk-0002wC-MU
	for grub-devel@gnu.org; Mon, 04 May 2009 08:27:38 -0400
Received: from mx20.gnu.org ([199.232.41.8]:29105)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <forumanarchy@gmail.com>)
	id 1M0xGk-0006cu-AY
	for grub-devel@gnu.org; Mon, 04 May 2009 08:27:38 -0400
Received: from qw-out-1920.google.com ([74.125.92.148])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1M0xGj-0004as-AF
	for grub-devel@gnu.org; Mon, 04 May 2009 08:27:37 -0400
Received: by qw-out-1920.google.com with SMTP id 4so2841519qwk.24
	for <grub-devel@gnu.org>; Mon, 04 May 2009 05:27:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=+BBOCPDRJC1MnNLSYHNVl6E2iKxGSTAwwqly52tq6mE=;
	b=Eh6n5+EtiKKKCmNRLX3TcjoVYMDdr1DzEswSUVEiAAw308Okc8hg6knMFGk+hUjNei
	x3H6WzBciYWDiLzHqRQYOdpohrXSfoqSs5HNGrpM9u46rHh0BwdZu0N9C4Do3YFMUKzM
	G9soWWV14a3TH6zRs4Bp58pqZ+uBlWi0skG9c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rGe4cRVUvXYzMZAT77iq4IxJHsJGQXJgng4UhQmZeaQbLXqqG0dlBqIFtBbx4U0Ah4
	1m25EXSvtF8n+1IXWod7nfeecKFfDMXagUZn730wr5ocQH0u6W5eErHwFDrdfao2S/M3
	PGB+HxcRcR9uZnmQO+PJYkM+JN0JUNbDmSVBM=
MIME-Version: 1.0
Received: by 10.220.73.203 with SMTP id r11mr9180206vcj.61.1241440053399; Mon, 
	04 May 2009 05:27:33 -0700 (PDT)
In-Reply-To: <20090503162856.GA22078@thorin>
References: <20090415185854.25415b00@debian> <20090502114058.GD28362@thorin>
	<7abf96460905021747g53730073m39daf797e9c5b98@mail.gmail.com>
	<20090503162856.GA22078@thorin>
Date: Mon, 4 May 2009 22:27:33 +1000
Message-ID: <7abf96460905040527v137c12f9q828704a32dc5b028@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: truecrypt support in grub ?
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
X-List-Received-Date: Mon, 04 May 2009 12:27:40 -0000

So I've got to use LUKS & FreeOTFE?

Seems a little hard... seeing as the different file-systems I need to
encrypt, including;

Ext3, HFS+, Ext4, NTFS, UFS2 & ZFS

Any other drive encryption tools you'd like to suggest, or should I
stick to TrueCrypt (will start using it once all my OSs are working
together)

On Mon, May 4, 2009 at 2:28 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, May 03, 2009 at 10:47:00AM +1000, Chip Panarchy wrote:
>> ^Ah.
>>
>> What would you suggest instead, for a free full-drive encryption?
>
> LUKS
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


