Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSifu-0002cl-4A
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 21:27:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSifq-0002Yd-TO
	for grub-devel@gnu.org; Mon, 11 Aug 2008 21:27:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSifp-0002VN-1u
	for grub-devel@gnu.org; Mon, 11 Aug 2008 21:27:46 -0400
Received: from [199.232.76.173] (port=54985 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSifo-0002V0-Pu
	for grub-devel@gnu.org; Mon, 11 Aug 2008 21:27:44 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:63136)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KSifo-0007Cm-Dv
	for grub-devel@gnu.org; Mon, 11 Aug 2008 21:27:44 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1081164tia.10
	for <grub-devel@gnu.org>; Mon, 11 Aug 2008 18:27:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=rCVofH0e9DEhMjZb43yWE0FNkPD8uKxttvL1H02Z44Y=;
	b=xiK0OJpXBrjTnIhVowljeYu5b/tCHW8LO5HKmaOygitXKBIsuxX1Md5kGTxkPkAut1
	4mSi8psn0Gl+lCTsXPZ+UNGWQK9D6wZblRJHFw4TzjhmNGuOIjjN6LuBt67uCPdM5VSW
	I0FOkO4gzdW3Vh7veC4FwhNVvrW2S8VIsKgqc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=AXuin5LDPzxXt+yROw/ftQ+nQluCDgMsu+iIpMlb9tMTOhxVA3CCVIJdhAQjx3yr45
	e+IanHE60Z73Tck8TAWp+jMU/vpWnlRpW4VeDCRcgO13tavnkcGV89lfeG9Rf9Mwatuz
	x9qUdLCUMzjPn5Y2t00LhVMzSEinLu5jkDRzI=
Received: by 10.110.15.19 with SMTP id 19mr10335941tio.42.1218504462190;
	Mon, 11 Aug 2008 18:27:42 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 11 Aug 2008 18:27:42 -0700 (PDT)
Message-ID: <ca0f59980808111827m46c952c0t35f87e773de8ad32@mail.gmail.com>
Date: Tue, 12 Aug 2008 09:27:42 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080811213240.GF6883@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808111403k6de00ae8gea8634d098449b85@mail.gmail.com>
	<20080811213240.GF6883@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Idea: use menu hook to implement the savedefault command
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
X-List-Received-Date: Tue, 12 Aug 2008 01:27:47 -0000

On Tue, Aug 12, 2008 at 5:32 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Aug 12, 2008 at 05:03:10AM +0800, Bean wrote:
>> Hi,
>>
>> Now it's possible to implement savedefault with load_env and save_env,
>> but the problem is we need to add it to every menuitem, it's tedious
>> process, and new item don't get it automatically.
>
> After discussing this on IRC, I just thought of another alternative.  We
> could add a pair of functions to update-grub_lib, like:
>
> begin_menuentry ()
> {
>  title=$1
>  echo "menuentry \"$title\" {"
>  echo "do some env-edit magic"
> }
>
> end_menuentry ()
> {
>  echo "}"
> }
>
> then have each of the /etc/grub.d modules that add menuentries use these
> functions instead of creating the menuentry directly.
>
> As a side-effect benefit, the /etc/grub.d modules become a bit more
> readable.

Hi,

Oh right, if you can do it in update-grub, it's probably better to do
it there. The above post also contain some idea about the
implementation of password command, perhaps I post a seperate post for
it.

-- 
Bean


