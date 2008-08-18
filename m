Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KV4Mg-0006YG-VW
	for mharc-grub-devel@gnu.org; Mon, 18 Aug 2008 09:01:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KV4Mb-0006W8-FN
	for grub-devel@gnu.org; Mon, 18 Aug 2008 09:01:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KV4MZ-0006Ud-LF
	for grub-devel@gnu.org; Mon, 18 Aug 2008 09:01:36 -0400
Received: from [199.232.76.173] (port=36953 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KV4MY-0006UR-NR
	for grub-devel@gnu.org; Mon, 18 Aug 2008 09:01:35 -0400
Received: from aybabtu.com ([69.60.117.155]:50131)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KV4MY-0006c5-Ay
	for grub-devel@gnu.org; Mon, 18 Aug 2008 09:01:34 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KV4Dv-0002KE-M7
	for grub-devel@gnu.org; Mon, 18 Aug 2008 14:52:40 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KV4LI-0000oW-3Q
	for grub-devel@gnu.org; Mon, 18 Aug 2008 15:00:16 +0200
Date: Mon, 18 Aug 2008 15:00:16 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080818130015.GA2908@thorin>
References: <20080817203538.GA27181@thorin> <20080817204201.GA1940@thorin>
	<ca0f59980808180357g5d76ea9dx70e31ed76b68679e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808180357g5d76ea9dx70e31ed76b68679e@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] cleanup in EFI Linux loader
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
X-List-Received-Date: Mon, 18 Aug 2008 13:01:37 -0000

On Mon, Aug 18, 2008 at 06:57:44PM +0800, Bean wrote:
> On Mon, Aug 18, 2008 at 4:42 AM, Robert Millan <rmh@aybabtu.com> wrote:
> > On Sun, Aug 17, 2008 at 10:35:38PM +0200, Robert Millan wrote:
> >> -  grub_printf ("   [Linux-EFI, setup=0x%x, size=0x%x]\n",
> >> +  grub_printf ("   [Linux, setup=0x%x, size=0x%x]\n",
> >
> > I looked at the other Linux loaders, and to be consistent this would have to
> > be "Linux-bzImage" instead.  I propose using that then.
> 
> Hi,
> 
> I check it with my macbook, the linux loader is still working with this patch.

Thanks for the test.  I'm checking it in.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


