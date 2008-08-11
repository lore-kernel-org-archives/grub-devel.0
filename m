Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSYFp-0003eo-NX
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 10:20:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSYFo-0003e8-4t
	for grub-devel@gnu.org; Mon, 11 Aug 2008 10:20:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSYFm-0003dL-M4
	for grub-devel@gnu.org; Mon, 11 Aug 2008 10:20:11 -0400
Received: from [199.232.76.173] (port=56996 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSYFm-0003dG-C1
	for grub-devel@gnu.org; Mon, 11 Aug 2008 10:20:10 -0400
Received: from aybabtu.com ([69.60.117.155]:56605)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KSYFm-0000tj-2n
	for grub-devel@gnu.org; Mon, 11 Aug 2008 10:20:10 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KSY7r-00068O-1N
	for grub-devel@gnu.org; Mon, 11 Aug 2008 16:11:59 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KSYEX-0004BA-Fv
	for grub-devel@gnu.org; Mon, 11 Aug 2008 16:18:53 +0200
Date: Mon, 11 Aug 2008 16:18:53 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080811141853.GA15950@thorin>
References: <ca0f59980808060402g475bc8feha5c13c1d5a8d73bb@mail.gmail.com>
	<87zlnkd9w8.fsf@xs4all.nl>
	<ca0f59980808110406qf4c2d5fg1ab57da272c3481b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808110406qf4c2d5fg1ab57da272c3481b@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] New command checktime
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
X-List-Received-Date: Mon, 11 Aug 2008 14:20:12 -0000

On Mon, Aug 11, 2008 at 07:06:11PM +0800, Bean wrote:
> --- /dev/null
> +++ b/commands/datetime.c
> @@ -0,0 +1,132 @@
> +/* datetime.c - Module to export datetime variables.  */

Shouldn't this be somewhere else?  (other than commands/)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


