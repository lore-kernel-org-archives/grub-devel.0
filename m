Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BreRZ-00017Y-GI
	for mharc-grub-devel@gnu.org; Mon, 02 Aug 2004 11:09:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BreRY-00017J-60
	for grub-devel@gnu.org; Mon, 02 Aug 2004 11:09:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BreRW-00016o-UN
	for grub-devel@gnu.org; Mon, 02 Aug 2004 11:09:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BreRW-00016l-RZ
	for grub-devel@gnu.org; Mon, 02 Aug 2004 11:09:38 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BreNs-0004MM-5n
	for grub-devel@gnu.org; Mon, 02 Aug 2004 11:05:52 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 7DC364F01; Mon,  2 Aug 2004 17:05:49 +0200 (CEST)
Date: Mon, 2 Aug 2004 17:05:49 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040802150549.GA15255@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200407312032.27650.okuji@enbug.org>
	<200408010009.38512.okuji@enbug.org>
	<87fz77eqam.fsf@marco.marco-g.com>
	<200408011300.57636.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200408011300.57636.okuji@enbug.org>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: usability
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
X-List-Received-Date: Mon, 02 Aug 2004 15:09:40 -0000

> > I think Thomas sent in a patch for this, right?  Could you please
> > review it?  You have more knowledge about module loading.
> 
> I think his patch is only for commands. Autoloading filesystem modules 
> is not implemented, and I want to have commands in the normal mode to 
> load/unload modules with/without resolving dependencies automatically.
> 
> BTW, one problem in his patch is that autocmd.lst is maintained 
> manually. It is better to generate this file automatically at the 
> compilation time.
> 

I wrote something about module loading to wiki. (ModuleLoading, one
click from TodoList (section grub-emu)).

Today, grub-emu contains some modules (compiled in). If there will be
way to run modules from unix, then we can replace function for
registering commands with function which will write module name and
function name to the file autocmd.lst. Other way is sed-like, but then
one must be carefull where the he writes the registration of commands.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.58661540554



