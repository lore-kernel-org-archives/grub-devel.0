Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8JyV-00053w-0p
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 15:02:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8JyS-00051q-SU
	for grub-devel@gnu.org; Mon, 16 Jun 2008 15:02:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8JyP-00050S-8e
	for grub-devel@gnu.org; Mon, 16 Jun 2008 15:02:40 -0400
Received: from [199.232.76.173] (port=39372 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8JyO-00050K-RR
	for grub-devel@gnu.org; Mon, 16 Jun 2008 15:02:36 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:24319)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8JyO-0002V4-5A
	for grub-devel@gnu.org; Mon, 16 Jun 2008 15:02:36 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1690689tia.10
	for <grub-devel@gnu.org>; Mon, 16 Jun 2008 12:02:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=YfpOXNsWLAai4yk7ws8Zhd3ukwWG+qmo/CuiuYNjBn0=;
	b=e0dtjHlIbGALJT08e0TMOgC7et/T2CF63UHFAFvTCwJNsxMznYrf2Jak6V/8mXLSeQ
	OdKUWhFjIMewgOr71DB0TE3p6667Dbnk/1Wr0TX0XJBDi/VcQh6LLO1mu9IVmCr6Bpp6
	XZDKMV0UU+TQYPsEUqU2GHlb5XzSEXYLaeej8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=hRa7RiQ0Fk6WZQVJhsqugS1HE30Whm+SKYKeA7EJwNqhf06r9ZleeT98p59d2UIWGl
	uS+zzA5v27z2gxeBiGS6j6/WiGRxEi4Yo3PU8ghez3PZdVHOlq/G/GRMXdpgyg3iUlTb
	Z46sH+hv+QiDo2hc3WvyntEX2rI455MCvHRvs=
Received: by 10.110.16.13 with SMTP id 13mr4535431tip.24.1213642954050;
	Mon, 16 Jun 2008 12:02:34 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 16 Jun 2008 12:02:34 -0700 (PDT)
Message-ID: <ca0f59980806161202w5135ad3bhb4bbfe8d6bb9b7e8@mail.gmail.com>
Date: Tue, 17 Jun 2008 03:02:34 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213579668.24272.1.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
	<1213372559.29669.14.camel@dv>
	<ca0f59980806131005u7f2c375uf5d536e297598af6@mail.gmail.com>
	<1213388057.21899.20.camel@dv> <20080614114344.GB5636@thorin>
	<ca0f59980806140917k53181c54ld00df1847015098d@mail.gmail.com>
	<ca0f59980806141032y354f48d2o4aab4655285b2157@mail.gmail.com>
	<1213579668.24272.1.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Some concern about the journal support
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
X-List-Received-Date: Mon, 16 Jun 2008 19:02:41 -0000

On Mon, Jun 16, 2008 at 9:27 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Sun, 2008-06-15 at 01:32 +0800, Bean wrote:
>
>> This patch revert ext2 and reiserfs driver to pre journal state. The
>> new journal support would be in a separate module and provide a
>> transparent mapping layer for the fs driver.
>
> Sounds good to me.

Committed.

-- 
Bean


